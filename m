From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] pythonPackages.pyramid_beaker: 0.7 -> 0.8, mark as broken
Date: Tue, 05 Apr 2016 20:42:54 +0000
Message-ID: <14480.patch.638b3dd62dcb@nixpkgs.nixlore.dev>
In-Reply-To: <14480@nixpkgs.nixlore.dev>
References: <14480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14480/commits/638b3dd62dcbd419d28402418c749d04077bc437
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beaker was updated to 1.8.0 which caused pyramid_beaker to fail tests.
0.8 was released in 2013.

(cherry picked from commit 5024e035428960b6177ab9c90879eb648f41ffa2)
---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aacc58a58466..f2198a1fb653 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6961,11 +6961,11 @@ in modules // {
 
 
   pyramid_beaker = buildPythonPackage rec {
-    name = "pyramid_beaker-0.7";
+    name = "pyramid_beaker-0.8";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/p/pyramid_beaker/${name}.tar.gz";
-      md5 = "acb863517a98b90b5f29648ce55dd563";
+      sha256 = "0hflx3qkcdml1mwpq53sz46s7jickpfn0zy0ns2c7j445j66bp3p";
     };
 
     propagatedBuildInputs = with self; [ beaker pyramid ];
@@ -6973,6 +6973,7 @@ in modules // {
     meta = {
       maintainers = with maintainers; [ iElectric ];
       platforms = platforms.all;
+      broken = true;
     };
   };
 
