From: "o1lo01ol1o" <tim.pierson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] drop 5.2.0
Date: Fri, 14 Jun 2019 17:46:02 +0000
Message-ID: <63134.patch.5fb072e952a9@nixpkgs.nixlore.dev>
In-Reply-To: <63134@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134/commits/5fb072e952a94a37542f4cedd8922a76c3e219a5
X-GitHub-Login: o1lo01ol1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/proj/5.2.0.nix | 20 --------------------
 pkgs/top-level/all-packages.nix           |  6 +-----
 2 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 pkgs/development/libraries/proj/5.2.0.nix

diff --git a/pkgs/development/libraries/proj/5.2.0.nix b/pkgs/development/libraries/proj/5.2.0.nix
deleted file mode 100644
index 8fb4515e70da..000000000000
--- a/pkgs/development/libraries/proj/5.2.0.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation {
-  name = "proj-5.2.0";
-
-  src = fetchurl {
-    url = https://download.osgeo.org/proj/proj-5.2.0.tar.gz;
-    sha256 = "0q3ydh2j8qhwlxmnac72pg69rw2znbi5b6k5wama8qmwzycr94gg";
-  };
-
-  doCheck = stdenv.is64bit;
-
-  meta = with stdenv.lib; {
-    description = "Cartographic Projections Library";
-    homepage = https://proj4.org;
-    license = licenses.mit;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ vbgl ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c51185bdfb2..ba94d750d49c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12645,11 +12645,7 @@ in
 
   prison = callPackage ../development/libraries/prison { };
   
-  proj = proj_6_1_0;
-
-  proj_6_1_0 = callPackage ../development/libraries/proj { };
-
-  proj_5_2_0 = callPackage ../development/libraries/proj/5.2.0.nix { };
+  proj = callPackage ../development/libraries/proj { };
 
   proselint = callPackage ../tools/text/proselint {
     inherit (python3Packages)
