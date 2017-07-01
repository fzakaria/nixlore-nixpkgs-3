From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use fetchFromGitHub
Date: Sat, 01 Jul 2017 01:09:00 +0000
Message-ID: <27004.patch.4d3f8e6318ea@nixpkgs.nixlore.dev>
In-Reply-To: <27004@nixpkgs.nixlore.dev>
References: <27004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27004/commits/4d3f8e6318ea2a2070a61094dfa91fc72e0b2a32
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/mypaint/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/mypaint/default.nix b/pkgs/applications/graphics/mypaint/default.nix
index 96bee0e7acdb..630834fc9e99 100644
--- a/pkgs/applications/graphics/mypaint/default.nix
+++ b/pkgs/applications/graphics/mypaint/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, gtk3, intltool, json_c, lcms2, libpng, librsvg,
+{ stdenv, fetchFromGitHub, gtk3, intltool, json_c, lcms2, libpng, librsvg,
   pkgconfig, python2Packages, scons, swig, wrapGAppsHook }:
 
 let
@@ -7,10 +7,12 @@ in stdenv.mkDerivation rec {
   name = "mypaint-${version}";
   version = "1.2.1";
 
-  src = fetchgit {
-    url = "https://github.com/mypaint/mypaint.git";
+  src = fetchFromGitHub {
+    owner = "mypaint";
+    repo = "mypaint";
     rev = "bcf5a28d38bbd586cc9d4cee223f849fa303864f";
     sha256 = "1zwx7n629vz1jcrqjqmw6vl6sxdf81fq6a5jzqiga8167gg8s9pf";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ intltool pkgconfig scons swig wrapGAppsHook ];
