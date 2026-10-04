From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/88] libreqos: pin bindgenHook to llvmPackages_21
Date: Sun, 04 Oct 2026 18:44:44 +0000
Message-ID: <570239.patch.9f560ec23ef1@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/9f560ec23ef11a58868223e98447dab6c2bcb78c
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bindgen 0.71.1 in lqos_sys fails with libclang >= 22 (generates 1-byte
opaque structs).

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/li/libreqos/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
index 1d359dfa54d5..d02e6a61074d 100644
--- a/pkgs/by-name/li/libreqos/package.nix
+++ b/pkgs/by-name/li/libreqos/package.nix
@@ -8,6 +8,7 @@
   nixosTests,
   # bpf
   llvmPackages,
+  llvmPackages_21,
   bpftools,
   libbpf,
   elfutils,
@@ -135,7 +136,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeBinaryWrapper
     pkg-config
     python3
-    rustPlatform.bindgenHook
+    # bindgen 0.71.1 fails with libclang >= 22 (generates 1-byte opaque structs)
+    (rustPlatform.bindgenHook.override { clang = llvmPackages_21.clang; })
   ];
 
   buildInputs = [
