From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] scx.rustscheds: prevent clang-wrapper noise, cleanup
Date: Thu, 26 Nov 2026 14:40:33 +0000
Message-ID: <593662.patch.6c6d1b977b11@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/6c6d1b977b1163227363406af411bc9e770ae30a
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144033.HpdLBPiqmvj2jjcFXl_PEVWianh2Y085Z90n6x22rFw@z>

---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index a2b1c314d337..32f3d86bfb70 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -9,7 +9,6 @@
   installShellFiles,
   elfutils,
   zlib,
-  zstd,
   fetchFromGitHub,
   fetchpatch2,
   protobuf,
@@ -73,25 +72,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     elfutils
     zlib
-    zstd
     openssl
   ];
 
   env = {
-    BPF_CLANG = lib.getExe llvmPackages.clang;
-    RUSTFLAGS = lib.concatStringsSep " " [
-      "-C relocation-model=pic"
-      "-C link-args=-lelf"
-      "-C link-args=-lz"
-      "-C link-args=-lzstd"
-    ];
+    BPF_CLANG = lib.getExe llvmPackages.clang-unwrapped;
+    # fatal error: 'errno.h' file not found
+    BPF_EXTRA_CFLAGS_PRE_INCL = "-idirafter ${lib.getInclude stdenv.cc.libc}/include";
     EXPECTED_SCHEDULERS = lib.concatStringsSep " " finalAttrs.passthru.schedulers;
   };
 
-  hardeningDisable = [
-    "zerocallusedregs"
-  ];
-
   # most of the tests rely on system CPU topology info,
   # which is not available in the sandbox
   doCheck = false;
