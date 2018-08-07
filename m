From: "Daniel Poelzleithner" <git@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix long lines and missing maintainers
Date: Tue, 07 Aug 2018 23:26:43 +0000
Message-ID: <44646.patch.36f7740fd5cb@nixpkgs.nixlore.dev>
In-Reply-To: <44646@nixpkgs.nixlore.dev>
References: <44646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44646/commits/36f7740fd5cb62a9d82b8f0ed86097ac6966364a
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                        | 5 +++++
 pkgs/development/python-modules/brother_ql/default.nix | 6 ++++--
 pkgs/development/python-modules/packbits/default.nix   | 2 +-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f628d3d8d71e..d38163656d2a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3134,6 +3134,11 @@
     github = "pneumaticat";
     name = "Kevin Liu";
   };
+  poelzi = {
+    email = "nixos@poelzi.org";
+    github = "poelzi";
+    name = "Daniel Poelzleithner";
+  };
   polyrod = {
     email = "dc1mdp@gmail.com";
     github = "polyrod";
diff --git a/pkgs/development/python-modules/brother_ql/default.nix b/pkgs/development/python-modules/brother_ql/default.nix
index dfd1eeba8ad0..2f25ac7b8348 100644
--- a/pkgs/development/python-modules/brother_ql/default.nix
+++ b/pkgs/development/python-modules/brother_ql/default.nix
@@ -14,9 +14,11 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ future packbits pillow pyusb ];
 
   meta = with stdenv.lib; {
-    description = "Python package for the raster language protocol of the Brother QL series label printers (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800, QL-820NWB, QL-1050 and more)";
+    description = ''Python package for the raster language protocol of the Brother QL series\
+                   label printers (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800,\
+                   QL-820NWB, QL-1050 and more)'';
     homepage = https://github.com/pklaus/brother_ql;
     license = licenses.gpl3;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ poelzi ];
   };
 }
diff --git a/pkgs/development/python-modules/packbits/default.nix b/pkgs/development/python-modules/packbits/default.nix
index 175eb746bb33..bc2217d2b2b4 100644
--- a/pkgs/development/python-modules/packbits/default.nix
+++ b/pkgs/development/python-modules/packbits/default.nix
@@ -14,6 +14,6 @@ buildPythonPackage rec {
     description = "PackBits encoder/decoder for Python";
     homepage = https://github.com/psd-tools/packbits;
     license = [ licenses.bsd2 ];
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ poelzi ];
   };
 }
