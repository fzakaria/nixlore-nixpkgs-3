From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/88] zig_0_{15,16}: fix build on Darwin with Clang 23
Date: Sun, 04 Oct 2026 18:44:28 +0000
Message-ID: <570239.patch.df2d8721f434@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/df2d8721f4348a29b9c20484a4206b6bbd931bab
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/generic.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index d300608b5d15..87f0f83048a5 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -60,7 +60,20 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "ZIG_TARGET_MCPU" "baseline")
     # always link against static build of LLVM
     (lib.cmakeBool "ZIG_STATIC_LLVM" true)
-  ];
+  ]
+  ++
+    lib.optionals
+      (
+        stdenv.hostPlatform.isDarwin
+        && builtins.elem (lib.versions.majorMinor finalAttrs.version) [
+          "0.15"
+          "0.16"
+        ]
+      )
+      [
+        # Generated zig2.c passes uintptr_t * to uint64_t * parameters on Darwin.
+        (lib.cmakeFeature "CMAKE_C_FLAGS" "-Wno-error=incompatible-pointer-types")
+      ];
 
   outputs = [
     "out"
