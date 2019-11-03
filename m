From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shogun: switch to using opencv3
Date: Sun, 03 Nov 2019 19:27:45 +0000
Message-ID: <72739.patch.eeb98c47861b@nixpkgs.nixlore.dev>
In-Reply-To: <72739@nixpkgs.nixlore.dev>
References: <72739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72739/commits/eeb98c47861be4ea9eccc94e01bfb23054e4da0f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opencv2 has known, unfixed security vulnerabilities
---
 .../science/machine-learning/shogun/default.nix             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/shogun/default.nix b/pkgs/applications/science/machine-learning/shogun/default.nix
index be15bba979ff..fad35063bd55 100644
--- a/pkgs/applications/science/machine-learning/shogun/default.nix
+++ b/pkgs/applications/science/machine-learning/shogun/default.nix
@@ -7,11 +7,11 @@
 , libarchive, libxml2
 # extra support
 , pythonSupport ? true, pythonPackages ? null
-, opencvSupport ? false, opencv ? null
+, opencvSupport ? false, opencv3 ? null
 }:
 
 assert pythonSupport -> pythonPackages != null;
-assert opencvSupport -> opencv != null;
+assert opencvSupport -> opencv3 != null;
 
 stdenv.mkDerivation rec {
   pname = "shogun";
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
       protobuf nlopt snappy swig (libarchive.dev) libxml2
     ]
     ++ optionals (pythonSupport) (with pythonPackages; [ python ply numpy ])
-    ++ optional  (opencvSupport) opencv;
+    ++ optional  (opencvSupport) opencv3;
 
   cmakeFlags = with lib; []
     ++ (optional (pythonSupport) "-DPythonModular=ON")
