From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swiftPackages.swift-build: drop --verbose when signing Swift libraries
Date: Wed, 30 Dec 2026 14:57:58 +0000
Message-ID: <609464.patch.da53af8aaf83@nixpkgs.nixlore.dev>
In-Reply-To: <609464@nixpkgs.nixlore.dev>
References: <609464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609464/commits/da53af8aaf839892f5cf17c30b070fd3f230cbae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29ef6ecd526c4c91fc9ee81ba89912552af448d0)
---
 .../swift/by-name/sw/swift-build/package.nix          |  3 +++
 ...08-drop-verbose-when-signing-swift-libraries.patch | 11 +++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0008-drop-verbose-when-signing-swift-libraries.patch

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index 983e37e9c2f8..9e2cffc92d04 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -124,6 +124,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Both CodeSign and CopySwiftLibs set CODESIGN_ALLOCATE, overriding sigtool's default.
     (replaceVars ./patches/0007-use-cctools-codesign-allocate.patch { inherit cctools; })
+    # FIXME: Drop once the sigtool version used here supports --verbose.
+    # https://github.com/nix-community/sigtool/pull/34
+    ./patches/0008-drop-verbose-when-signing-swift-libraries.patch
   ];
 
   # FIXME: Make this a patch
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0008-drop-verbose-when-signing-swift-libraries.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0008-drop-verbose-when-signing-swift-libraries.patch
new file mode 100644
index 000000000000..35ce97cb631b
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0008-drop-verbose-when-signing-swift-libraries.patch
@@ -0,0 +1,11 @@
+--- a/Sources/SWBTaskExecution/TaskActions/EmbedSwiftStdLibTaskAction.swift
++++ b/Sources/SWBTaskExecution/TaskActions/EmbedSwiftStdLibTaskAction.swift
+@@ -649,7 +649,7 @@
+             logV("Codesigning \(dst.str)")
+
+             // Build the codesign invocation.
+-            var arguments = ["--force", "--sign", codeSignIdentity!, "--verbose"]
++            var arguments = ["--force", "--sign", codeSignIdentity!]
+
+             if let k = keychain {
+                 arguments.append(contentsOf: ["--keychain", k])
