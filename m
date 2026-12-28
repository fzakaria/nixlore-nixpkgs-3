From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig_0_16: fix build on Darwin with Clang 23
Date: Mon, 28 Dec 2026 03:52:15 +0000
Message-ID: <608337.patch.2e113230c576@nixpkgs.nixlore.dev>
In-Reply-To: <608337@nixpkgs.nixlore.dev>
References: <608337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608337/commits/2e113230c576aba9da65451dfba65fe785afab86
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/generic.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index d300608b5d15..51a68fdc97bc 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -60,7 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "ZIG_TARGET_MCPU" "baseline")
     # always link against static build of LLVM
     (lib.cmakeBool "ZIG_STATIC_LLVM" true)
-  ];
+  ]
+  ++
+    lib.optionals (stdenv.hostPlatform.isDarwin && lib.versions.majorMinor finalAttrs.version == "0.16")
+      [
+        # Generated zig2.c passes uintptr_t * to uint64_t * parameters on Darwin.
+        (lib.cmakeFeature "CMAKE_C_FLAGS" "-Wno-error=incompatible-pointer-types")
+      ];
 
   outputs = [
     "out"
