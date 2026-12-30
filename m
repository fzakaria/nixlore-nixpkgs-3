From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swiftPackages.swift-build: fix codesign_allocate path on Darwin
Date: Wed, 30 Dec 2026 14:57:57 +0000
Message-ID: <609464.patch.5347d42789f5@nixpkgs.nixlore.dev>
In-Reply-To: <609464@nixpkgs.nixlore.dev>
References: <609464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609464/commits/5347d42789f543e36967d59e5aa500589c772fc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d85bd524bea0166b7d15a07da4b672de6fd608c8)
---
 .../swift/by-name/sw/swift-build/package.nix        |  4 ++++
 .../0007-use-cctools-codesign-allocate.patch        | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0007-use-cctools-codesign-allocate.patch

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index 5ebf3068f456..983e37e9c2f8 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -120,6 +120,10 @@ stdenv.mkDerivation (finalAttrs: {
       revert = true;
       hash = "sha256-kO3ouwJ1nXmLsWXIw+5+Y6bMlvV5pYLB67VrnJKXuBk=";
     })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Both CodeSign and CopySwiftLibs set CODESIGN_ALLOCATE, overriding sigtool's default.
+    (replaceVars ./patches/0007-use-cctools-codesign-allocate.patch { inherit cctools; })
   ];
 
   # FIXME: Make this a patch
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0007-use-cctools-codesign-allocate.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0007-use-cctools-codesign-allocate.patch
new file mode 100644
index 000000000000..e0458aece1f1
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0007-use-cctools-codesign-allocate.patch
@@ -0,0 +1,13 @@
+--- a/Sources/SWBCore/SpecImplementations/Tools/CodeSign.swift
++++ b/Sources/SWBCore/SpecImplementations/Tools/CodeSign.swift
+@@ -330,8 +330,8 @@
+     ) -> [String: String] {
+         // Use the path to the given codesign allocate tool or try to evaluate it.
+         var codesignAllocate = Path(codesignAllocate ?? cbc.scope.evaluate(BuiltinMacros.CODESIGN_ALLOCATE))
+-        if codesignAllocate.isEmpty {
+-            codesignAllocate = Path("codesign_allocate")
++        if codesignAllocate.isEmpty || codesignAllocate == Path("codesign_allocate") {
++            codesignAllocate = Path("@cctools@/bin/codesign_allocate")
+         }
+         if !codesignAllocate.isAbsolute {
+             // FIXME: Should we report an error/warning if we can't find the tool?
