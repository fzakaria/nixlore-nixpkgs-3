From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Added config option for releasePath
Date: Mon, 23 Jul 2018 20:37:27 +0000
Message-ID: <44029.patch.f702057151fc@nixpkgs.nixlore.dev>
In-Reply-To: <44029@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029/commits/f702057151fc57f5dbae355b8882a40c01db5785
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cplex/default.nix | 13 +++++++------
 pkgs/top-level/all-packages.nix                  |  2 +-
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index 94bd666858cf..8a16682ee517 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, makeWrapper, openjdk, gtk2, xorg, glibcLocales, releasePath ? null }:
+{ stdenv, makeWrapper, openjdk, gtk2, xorg, glibcLocales, config, pkgs, releasePath }:
 
 # To use this package, you need to download your own cplex installer from IBM
 # and override the releasePath attribute to point to the location of the file.  
@@ -12,15 +12,16 @@ stdenv.mkDerivation rec {
   version = "128";
   
   src =
-    if builtins.isNull releasePath then
+    if builtins.isNull releasePath then 
       throw ''
-       
         This nix expression requires that the cplex installer is already
-        downloaded to your machine. Get it from IBM 
+        downloaded to your machine. Get it from IBM: 
         https://developer.ibm.com/docloud/blog/2017/12/20/cplex-optimization-studio-12-8-now-available/ 
-        and override the releasePath attribute to point to the location of the
-        file. 
 
+        Set `cplex.releasePath = /path/to/download;` in your
+        ~/.config/nixpkgs/config.nix for `nix-*` commands, or
+        `config.cplex.releasePath = /path/to/download;` in your
+        `configuration.nix` for NixOS.
       ''
     else
       releasePath;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a802170b4dcc..736f5f263e10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1111,7 +1111,7 @@ with pkgs;
     flex = flex_2_5_35;
   };
 
-  cplex = callPackage ../applications/science/math/cplex { };
+  cplex = callPackage ../applications/science/math/cplex { releasePath = config.cplex.releasePath or null; };
 
   cpulimit = callPackage ../tools/misc/cpulimit { };
 
