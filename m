From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] Revert "pythonPackages.uritemplate: 0.6 -> 3.0.0"
Date: Thu, 05 Apr 2018 10:24:09 +0000
Message-ID: <38456.patch.203663db74fa@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456/commits/203663db74fa57ce459fe961bd5b611b660eb997
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e50f34e2825f9a4be388e823e6b145f238dab4a0.
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 591e1637e220..c6982df62d83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16722,11 +16722,11 @@ in {
 
   uritemplate = buildPythonPackage rec {
     name = "uritemplate-${version}";
-    version = "3.0.0";
+    version = "0.6";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/u/uritemplate/${name}.tar.gz";
-      sha256 = "0781gm9g34wa0asc19dx81ng0nqq07igzv3bbvdqmz13pv7469n0";
+      sha256 = "1zapwg406vkwsirnzc6mwq9fac4az8brm6d9bp5xpgkyxc5263m3";
     };
 
     # No tests in archive
