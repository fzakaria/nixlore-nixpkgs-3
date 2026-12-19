From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swiftPackages.swift-build: move tool lookups into patches
Date: Sat, 19 Dec 2026 22:38:41 +0000
Message-ID: <604832.patch.a195c30e6ec9@nixpkgs.nixlore.dev>
In-Reply-To: <604832@nixpkgs.nixlore.dev>
References: <604832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604832/commits/a195c30e6ec940b295bb9a71a55ccd7d5403020e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../swift/by-name/sw/swift-build/package.nix  | 18 +-----
 .../patches/0003-find-bundles-in-store.patch  | 57 ++++++++++++++++++-
 ...Swift-Build-find-things-in-the-store.patch | 11 +++-
 3 files changed, 66 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index 5ebf3068f456..19722f593035 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -106,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     # are not true for the toolchain Nixpkgs.
     (replaceVars ./patches/0004-Help-Swift-Build-find-things-in-the-store.patch {
       store-dir = builtins.storeDir;
+      swift-plugin-server = lib.getExe' swift.swiftc "swift-plugin-server";
     })
     # Swift Build expects to find the testing macros in the toolchain path starting at `usr/lib/swift/host/testing`,
     # but the Nixpkgs toolchain installs them to `lib/swift/host/testing`.
@@ -122,24 +123,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  # FIXME: Make this a patch
-  postPatch = ''
-    # Allow Swift Build to find `SWBBuildServiceBundle` in `$out/libexec`.
-    substituteInPlace Sources/SwiftBuild/SWBBuildServiceConnection.swift \
-      --replace-fail 'Bundle(for: SWBBuildServiceConnection.self).bundleURL.deletingLastPathComponent()' 'URL(filePath: "@lib@/libexec")' \
-      --replace-fail 'Bundle.main.executableURL?.deletingLastPathComponent()' '.some(URL(filePath: "@lib@/libexec"))?' \
-      --replace-fail '@lib@' "''${!outputLib}"
-
-    # Use the path to `swift` to find the plugin server binary
-    substituteInPlace Sources/SWBCore/Settings/Settings.swift \
-      --replace-fail '\(toolchain.path.str)/usr/bin/swift-plugin-server' ${lib.getExe' swift.swiftc "swift-plugin-server"}
-  '';
-
   strictDeps = true;
 
   cmakeFlags = [
     # The CMake hook doesn’t set `${CMAKE_INSTALL_DATADIR}` to a store path, so it needs to be specified manually.
     (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "${placeholder "lib"}/share")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBEXECDIR" "${placeholder "lib"}/libexec")
   ];
 
   preConfigure = ''
@@ -167,9 +156,6 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
 
   postInstall = ''
-    mkdir -p "''${!outputLib}/libexec"
-    mv "''${!outputBin}/bin/SWBBuildServiceBundle" "''${!outputLib}/libexec/SWBBuildServiceBundle"
-
     # Install the swiftmodules.
     mkdir -p "''${!outputDev}/lib/swift/${swiftPlatform}"
     cp -v swift/*.swiftmodule "''${!outputDev}/lib/swift/${swiftPlatform}"
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0003-find-bundles-in-store.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0003-find-bundles-in-store.patch
index f674b82335bd..80f300e26d58 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0003-find-bundles-in-store.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0003-find-bundles-in-store.patch
@@ -4,8 +4,11 @@ Date: Sat, 13 Dec 2025 09:40:18 -0500
 Subject: [PATCH 3/6] find-bundles-in-store
 
 ---
- Sources/CMakeLists.txt | 11 +++++------
- 1 file changed, 5 insertions(+), 6 deletions(-)
+ Sources/CMakeLists.txt                            | 11 +++++------
+ Sources/SWBBuildServiceBundle/CMakeLists.txt       |  2 +-
+ Sources/SwiftBuild/CMakeLists.txt                  |  4 +++-
+ Sources/SwiftBuild/SWBBuildServiceConnection.swift | 13 ++-----------
+ 4 files changed, 11 insertions(+), 19 deletions(-)
 
 diff --git a/Sources/CMakeLists.txt b/Sources/CMakeLists.txt
 index 7be9a7c4..ad641c54 100644
@@ -43,6 +46,56 @@ index 7be9a7c4..ad641c54 100644
  endfunction()
  
  add_subdirectory(SWBCSupport)
+diff --git a/Sources/SWBBuildServiceBundle/CMakeLists.txt b/Sources/SWBBuildServiceBundle/CMakeLists.txt
+--- a/Sources/SWBBuildServiceBundle/CMakeLists.txt
++++ b/Sources/SWBBuildServiceBundle/CMakeLists.txt
+@@ -19,6 +19,6 @@
+   SWBUtil
+   SWBCore)
+
+-install(TARGETS SWBBuildServiceBundle)
++install(TARGETS SWBBuildServiceBundle DESTINATION ${CMAKE_INSTALL_LIBEXECDIR})
+
+ set_property(GLOBAL APPEND PROPERTY SWIFTBUILD_EXPORTS SWBBuildServiceBundle)
+diff --git a/Sources/SwiftBuild/CMakeLists.txt b/Sources/SwiftBuild/CMakeLists.txt
+--- a/Sources/SwiftBuild/CMakeLists.txt
++++ b/Sources/SwiftBuild/CMakeLists.txt
+@@ -11,3 +11,5 @@
++configure_file(SWBBuildServiceConnection.swift SWBBuildServiceConnection.swift @ONLY)
++
+ add_library(SwiftBuild
+   CompatibilityShims.swift
+   ConsoleCommands/SWBServiceConsoleBuildCommand.swift
+@@ -38,7 +40,7 @@
+   SWBBuildRequest.swift
+   SWBBuildServer.swift
+   SWBBuildService.swift
+-  SWBBuildServiceConnection.swift
++  ${CMAKE_CURRENT_BINARY_DIR}/SWBBuildServiceConnection.swift
+   SWBBuildServiceConsole.swift
+   SWBBuildServiceSession.swift
+   SWBBuildTargetInfo.swift
+diff --git a/Sources/SwiftBuild/SWBBuildServiceConnection.swift b/Sources/SwiftBuild/SWBBuildServiceConnection.swift
+--- a/Sources/SwiftBuild/SWBBuildServiceConnection.swift
++++ b/Sources/SwiftBuild/SWBBuildServiceConnection.swift
+@@ -521,15 +521,6 @@
+         let executableName = hostOperatingSystem.imageFormat.executableName(basename: "SWBBuildServiceBundle")
+-
+-        // Look for the service next to the running image (Swift package builds)
+-        if let localURL = Bundle(for: SWBBuildServiceConnection.self).bundleURL.deletingLastPathComponent().appendingPathComponent(executableName) as URL?, let localURLPath = try? localURL.filePath, FileManager.default.isExecutableFile(atPath: localURLPath.str) {
+-            if useASanMode, let asanLocalURL = localURL.asanURLVariant {
+-                return BuildServiceLocation(executable: asanLocalURL)
+-            }
+-            return BuildServiceLocation(executable: localURL)
+-        }
+-
+-        // Look for the service next to the running executable
+-        if let localURL = Bundle.main.executableURL?.deletingLastPathComponent().appendingPathComponent(executableName), let localURLPath = try? localURL.filePath, FileManager.default.isExecutableFile(atPath: localURLPath.str) {
++        let localURL = URL(filePath: "@CMAKE_INSTALL_LIBEXECDIR@").appendingPathComponent(executableName)
++        if let localURLPath = try? localURL.filePath, FileManager.default.isExecutableFile(atPath: localURLPath.str) {
+             if useASanMode, let asanLocalURL = localURL.asanURLVariant {
+                 return BuildServiceLocation(executable: asanLocalURL)
+             }
 -- 
 2.54.0
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0004-Help-Swift-Build-find-things-in-the-store.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0004-Help-Swift-Build-find-things-in-the-store.patch
index b4649ad3dedb..31207d49b388 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0004-Help-Swift-Build-find-things-in-the-store.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0004-Help-Swift-Build-find-things-in-the-store.patch
@@ -4,9 +4,9 @@ Date: Fri, 25 Sep 2026 09:17:33 -0400
 Subject: [PATCH 4/6] Help Swift Build find things in the store
 
 ---
- Sources/SWBCore/Settings/Settings.swift |  5 ++++-
+ Sources/SWBCore/Settings/Settings.swift |  7 +++++--
  Sources/SWBCore/ToolchainRegistry.swift | 17 +++++++++++++----
- 2 files changed, 17 insertions(+), 5 deletions(-)
+ 2 files changed, 18 insertions(+), 6 deletions(-)
 
 diff --git a/Sources/SWBCore/Settings/Settings.swift b/Sources/SWBCore/Settings/Settings.swift
 index 5c531d00..d1deb913 100644
@@ -24,6 +24,13 @@ index 5c531d00..d1deb913 100644
                      // On Windows the Swift toolchain's "developer dir" is mapped to %APPDATA%\Local\Programs\Swift, which doesn't have these directories
                      paths.append(path.join("usr").join("bin"))
                      paths.append(path.join("usr").join("local").join("bin"))
+@@ -4771,5 +4774,5 @@
+             // a different toolchain itself. Use external plugin flags which
+             // reference plugins from the XcodeDefault toolchain.
+-            return ["-external-plugin-path", "\(toolchain.path.str)\(testingPluginsPath)#\(toolchain.path.str)/usr/bin/swift-plugin-server"]
++            return ["-external-plugin-path", "\(toolchain.path.str)\(testingPluginsPath)#@swift-plugin-server@"]
+         }
+     }
 diff --git a/Sources/SWBCore/ToolchainRegistry.swift b/Sources/SWBCore/ToolchainRegistry.swift
 index 24212280..27b6f5c2 100644
 --- a/Sources/SWBCore/ToolchainRegistry.swift
