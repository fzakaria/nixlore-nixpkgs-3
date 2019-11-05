From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: 7.1.1 -> 8.1.1
Date: Tue, 05 Nov 2019 00:28:07 +0000
Message-ID: <72807.patch.fcab4140b63e@nixpkgs.nixlore.dev>
In-Reply-To: <72807@nixpkgs.nixlore.dev>
References: <72807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72807/commits/fcab4140b63ebf478a6ccadf67ca558091eb0950
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
index 3cb8998485a9..1e430a97772e 100644
--- a/pkgs/development/libraries/vtk/default.nix
+++ b/pkgs/development/libraries/vtk/default.nix
@@ -8,7 +8,7 @@ with stdenv.lib;
 
 let
   os = stdenv.lib.optionalString;
-  majorVersion = "7.1";
+  majorVersion = "8.1";
   minorVersion = "1";
   version = "${majorVersion}.${minorVersion}";
 in
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   name = "vtk-${os (qtLib != null) "qvtk-"}${version}";
   src = fetchurl {
     url = "${meta.homepage}files/release/${majorVersion}/VTK-${version}.tar.gz";
-    sha256 = "0nm7xwwj7rnsxjdv2ssviys8nhci4n9iiiqm2y14s520hl2dsp1d";
+    sha256 = "0933fg5lcq3vv50nlqr0rxkahs5b8p3nv57yb62wbagh811rp83i";
   };
 
   nativeBuildInputs = [ cmake ];
