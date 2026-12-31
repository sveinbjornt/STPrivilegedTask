// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "STPrivilegedTask",
    platforms: [.macOS(.v10_13)],
    products: [.library(name: "STPrivilegedTask", targets: ["STPrivilegedTask"])],
    targets: [
        .target(
            name: "STPrivilegedTask",
            path: ".",
            exclude: ["PrivilegedTaskExample", "README.md", "LICENSE.txt", "STPrivilegedTask.podspec", "screenshot.png"],
            sources: ["STPrivilegedTask.m"],
            publicHeadersPath: "include",
            linkerSettings: [.linkedFramework("Cocoa"), .linkedFramework("Security")]
        )
    ]
)
