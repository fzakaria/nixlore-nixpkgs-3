From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] netcdffortran: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:25:15 +0000
Message-ID: <605533.patch.d511673320b2@nixpkgs.nixlore.dev>
In-Reply-To: <605533@nixpkgs.nixlore.dev>
References: <605533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605533/commits/d511673320b2aaec7d3b8ebc12b8f4ae4be1fd94
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ne/netcdffortran/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ne/netcdffortran/package.nix b/pkgs/by-name/ne/netcdffortran/package.nix
index 0891559c5b78..f7b69ff54eaf 100644
--- a/pkgs/by-name/ne/netcdffortran/package.nix
+++ b/pkgs/by-name/ne/netcdffortran/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-nC93NcA4VJbrqaLwyhjP10j/t6rQSYcAzKBxclpZVe0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ gfortran ];
   buildInputs = [
     netcdf
@@ -32,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
     FCFLAGS = toString [ "-std=legacy" ];
   };
 
+  # nf-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/nf-config
+  '';
+
   meta = {
     description = "Fortran API to manipulate netcdf files";
     mainProgram = "nf-config";
