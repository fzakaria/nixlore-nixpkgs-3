From: "John Cotton Ericson" <jcericson@macos-ny-2.office.obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] numpy: Use blas and lapack dev outputs for include dirs
Date: Mon, 20 Apr 2020 19:04:32 +0000
Message-ID: <85631.patch.4ff9d2672a03@nixpkgs.nixlore.dev>
In-Reply-To: <85631@nixpkgs.nixlore.dev>
References: <85631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85631/commits/4ff9d2672a034151239cd84873b34ddadbcaac84
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 7009d1d1cd03..cdfe9db5d2b2 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -19,7 +19,7 @@ let
     name = "site.cfg";
     text = (lib.generators.toINI {} {
       ${blas.implementation} = {
-        include_dirs = "${blas}/include:${lapack}/include";
+        include_dirs = "${lib.getDev blas}/include:${lib.getDev lapack}/include";
         library_dirs = "${blas}/lib:${lapack}/lib";
         libraries = "lapack,lapacke,blas,cblas";
       };
