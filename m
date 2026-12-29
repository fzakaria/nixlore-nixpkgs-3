From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.numba: 0.68.0 -> 0.68.1
Date: Tue, 29 Dec 2026 10:50:51 +0000
Message-ID: <608874.patch.294ad9e2ee62@nixpkgs.nixlore.dev>
In-Reply-To: <608874@nixpkgs.nixlore.dev>
References: <608874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608874/commits/294ad9e2ee621e1263b80f7f55859fdca8954d1c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numba/numba/compare/0.68.0...0.68.1

Changelog: https://numba.readthedocs.io/en/stable/release/0.68.1-notes.html
---
 pkgs/development/python-modules/numba/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 05db2226af73..6fc793f46ad1 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -56,7 +56,7 @@ let
       "${addDriverRunpath.driverLink}/lib";
 in
 buildPythonPackage (finalAttrs: {
-  version = "0.68.0";
+  version = "0.68.1";
   pname = "numba";
   pyproject = true;
 
@@ -72,7 +72,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/numba/_version.py
     '';
-    hash = "sha256-ESDEhvodemsIFOUsp/Bpj4DGbUf/w4ALE28+8zp6Crc=";
+    hash = "sha256-HGPXdaGtX9sNU9UsLUenazGyf9oUTzD1ocrG+DID+6w=";
   };
 
   patches = lib.optionals cudaSupport [
