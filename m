From: "o1lo01ol1o" <tim.pierson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] bump proj to 6.1.0
Date: Fri, 14 Jun 2019 17:46:00 +0000
Message-ID: <63134.patch.290e8745ebe9@nixpkgs.nixlore.dev>
In-Reply-To: <63134@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134/commits/290e8745ebe9069025a73787a8aa1c550455b80f
X-GitHub-Login: o1lo01ol1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/proj/5.2.0.nix   | 20 ++++++++++++++++++++
 pkgs/development/libraries/proj/default.nix |  9 +++++----
 pkgs/top-level/all-packages.nix             |  6 +++++-
 3 files changed, 30 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/proj/5.2.0.nix

diff --git a/pkgs/development/libraries/proj/5.2.0.nix b/pkgs/development/libraries/proj/5.2.0.nix
new file mode 100644
index 000000000000..8fb4515e70da
--- /dev/null
+++ b/pkgs/development/libraries/proj/5.2.0.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation {
+  name = "proj-5.2.0";
+
+  src = fetchurl {
+    url = https://download.osgeo.org/proj/proj-5.2.0.tar.gz;
+    sha256 = "0q3ydh2j8qhwlxmnac72pg69rw2znbi5b6k5wama8qmwzycr94gg";
+  };
+
+  doCheck = stdenv.is64bit;
+
+  meta = with stdenv.lib; {
+    description = "Cartographic Projections Library";
+    homepage = https://proj4.org;
+    license = licenses.mit;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ vbgl ];
+  };
+}
diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index 8fb4515e70da..d01a8c101ba8 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -1,15 +1,16 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, sqlite, pkg-config  }:
 
 stdenv.mkDerivation {
-  name = "proj-5.2.0";
+  name = "proj-6.1.0";
 
   src = fetchurl {
-    url = https://download.osgeo.org/proj/proj-5.2.0.tar.gz;
-    sha256 = "0q3ydh2j8qhwlxmnac72pg69rw2znbi5b6k5wama8qmwzycr94gg";
+    url = https://download.osgeo.org/proj/proj-6.1.0.tar.gz;
+    sha256 = "0240g1jdqj6qj40sjrz8bwi0nhzb8irvv71llhyz1lhr8g2naqb7";
   };
 
   doCheck = stdenv.is64bit;
 
+  buildInputs = [ sqlite pkg-config ];
   meta = with stdenv.lib; {
     description = "Cartographic Projections Library";
     homepage = https://proj4.org;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48fbae1ebbc9..f9cbfb60645b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12631,8 +12631,12 @@ in
   primesieve = callPackage ../development/libraries/science/math/primesieve { };
 
   prison = callPackage ../development/libraries/prison { };
+  
+  proj = proj_6_1_0;
 
-  proj = callPackage ../development/libraries/proj { };
+  proj_6_1_0 = callPackage ../development/libraries/proj { };
+
+  proj_5_2_0 = callPackage ../development/libraries/proj/5.2.0.nix { };
 
   proselint = callPackage ../tools/text/proselint {
     inherit (python3Packages)
