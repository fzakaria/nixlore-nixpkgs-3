From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparse: 0.6.5-rc1-unstable-2025-12-18 -> 0.6.5-rc1-unstable-2026-12-29
Date: Sat, 02 Jan 2027 06:16:02 +0000
Message-ID: <610448.patch.e079c88fbf17@nixpkgs.nixlore.dev>
In-Reply-To: <610448@nixpkgs.nixlore.dev>
References: <610448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610448/commits/e079c88fbf1795c4d667cd7828be9548260f1b01
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build in nixos-unstable.
---
 pkgs/by-name/sp/sparse/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/sparse/package.nix b/pkgs/by-name/sp/sparse/package.nix
index a9a45a26ba47..26c764fde1e3 100644
--- a/pkgs/by-name/sp/sparse/package.nix
+++ b/pkgs/by-name/sp/sparse/package.nix
@@ -16,17 +16,18 @@ let
 in
 stdenv.mkDerivation {
   pname = "sparse";
-  version = "0.6.5-rc1-unstable-2025-12-18";
+  version = "0.6.5-rc1-unstable-2026-12-29";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/devel/sparse/sparse.git";
-    rev = "37156835e3d725b6d750f000be33ba3814bb2310";
-    hash = "sha256-662n1ENn8ZsiBtSBx6Vr1MrRAwzvob0Y1ifnBVtfB5k=";
+    rev = "28d5bf99a88e136534bd5f38ab87ddd85121feca";
+    hash = "sha256-2TXwvOExVnnwZ0p/4Z764TtCHDCbxzEFDwJqTet2V/8=";
   };
 
   preConfigure = ''
     sed -i 's|"/usr/include"|"${stdenv.cc.libc.dev}/include"|' pre-process.c
     sed -i 's|qx(\$ccom -print-file-name=)|"${GCC_BASE}"|' cgcc
+    patchShebangs .
   '';
 
   makeFlags = [
