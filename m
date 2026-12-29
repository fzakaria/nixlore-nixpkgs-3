From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swiftpmHook: pass framework search paths to the linker
Date: Tue, 29 Dec 2026 13:56:24 +0000
Message-ID: <608940.patch.f857b56dfbe5@nixpkgs.nixlore.dev>
In-Reply-To: <608940@nixpkgs.nixlore.dev>
References: <608940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608940/commits/f857b56dfbe5337a46cbeeecac6c2f2dd2f954a9
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tests/private-frameworks/package.nix      | 32 +++++++++++
 .../private-frameworks/src/Package.swift      | 14 +++++
 .../private-frameworks/src/Sources/main.swift |  1 +
 .../by-name/sw/swiftpmHook/setup-hook.sh      | 53 ++++++++-----------
 4 files changed, 69 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/package.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/src/Sources/main.swift

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/package.nix
new file mode 100644
index 000000000000..d75b0ea43216
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/package.nix
@@ -0,0 +1,32 @@
+{
+  apple-sdk,
+  lib,
+  stdenv,
+  swift,
+  swiftpm,
+}:
+
+stdenv.mkDerivation {
+  name = "test-swiftpm-private-frameworks";
+  src = ./src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    apple-sdk.privateFrameworksHook
+    swift
+    swiftpm
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    test -x "$(swiftpmBinPath)/private-frameworks"
+    touch "$out"
+
+    runHook postInstall
+  '';
+
+  meta.platforms = lib.platforms.darwin;
+}
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/src/Package.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/src/Package.swift
new file mode 100644
index 000000000000..6cfdfd943ad6
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/src/Package.swift
@@ -0,0 +1,14 @@
+// swift-tools-version: 6.2
+
+import PackageDescription
+
+let package = Package(
+    name: "private-frameworks",
+    targets: [
+        .executableTarget(
+            name: "private-frameworks",
+            path: "Sources",
+            linkerSettings: [.linkedFramework("CommerceKit")]
+        )
+    ]
+)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/src/Sources/main.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/src/Sources/main.swift
new file mode 100644
index 000000000000..f7cf60e14f9a
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/private-frameworks/src/Sources/main.swift
@@ -0,0 +1 @@
+print("Hello, world!")
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
index 6cd3c34dc160..2ae662f32792 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmHook/setup-hook.sh
@@ -140,42 +140,33 @@ fi
 # Based on CMake’s setup-hook
 makeSwiftPMFindLibs() {
     local -A swiftpmLibFlags
-    isystem_seen=
-    iframework_seen=
-    for flag in ${NIX_CFLAGS_COMPILE-} ${NIX_LDFLAGS-}; do
-        if test -n "$isystem_seen" && test -d "$flag"; then
-            isystem_seen=
-            swiftpmLibFlags["${flag}"]="-Xcc -isystem -Xcc"
-        elif test -n "$iframework_seen" && test -d "$flag"; then
-            iframework_seen=
-            swiftpmLibFlags["${flag}"]="-Xcc -iframework -Xcc"
-        else
-            isystem_seen=
-            iframework_seen=
+    local var flag pending
+    for var in NIX_CFLAGS_COMPILE NIX_LDFLAGS; do
+        pending=
+        for flag in ${!var-}; do
+            if [[ -n $pending && -d $flag ]]; then
+                swiftpmLibFlags["$flag"]="-Xcc $pending -Xcc"
+                pending=
+                continue
+            fi
+            pending=
             case $flag in
-            -I*)
-                swiftpmLibFlags["${flag:2}"]="-Xcc -I -Xcc"
-                ;;
-            -L*)
-                swiftpmLibFlags["${flag:2}"]="-Xlinker -L -Xlinker"
-                ;;
-            -F*)
-                swiftpmLibFlags["${flag:2}"]="-Xcc -F -Xcc"
-                ;;
-            -isystem)
-                isystem_seen=1
-                ;;
-            -iframework)
-                iframework_seen=1
-                ;;
+                -I?*) swiftpmLibFlags["${flag:2}"]="-Xcc -I -Xcc" ;;
+                -L?*) swiftpmLibFlags["${flag:2}"]="-Xlinker -L -Xlinker" ;;
+                -F?*)
+                    swiftpmLibFlags["${flag:2}"]="-Xcc -F -Xcc"
+                    if [[ $var == NIX_LDFLAGS ]]; then
+                        appendToVar swiftpmFlags -Xlinker "$flag"
+                    fi
+                    ;;
+                -isystem|-iframework) pending=$flag ;;
             esac
-        fi
+        done
     done
     for flag in "${!swiftpmLibFlags[@]}"; do
         appendToVar swiftpmFlags ${swiftpmLibFlags["${flag}"]} "$flag"
     done
 }
 
-# not using setupHook, because it could be a setupHook adding additional
-# include flags to NIX_CFLAGS_COMPILE
-postHooks+=(makeSwiftPMFindLibs)
+# Collect search paths after preConfigure hooks such as privateFrameworksHook.
+preBuildHooks+=(makeSwiftPMFindLibs)
