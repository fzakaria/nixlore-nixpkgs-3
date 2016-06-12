From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] wxmaxima: 15.04.0 -> 16.04.2
Date: Sun, 12 Jun 2016 19:59:10 +0000
Message-ID: <16192.patch.13fbe4e76d9d@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192/commits/13fbe4e76d9dc985ea3ac3b331c1404d46cd73e6
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- uses fetchFromGitHub to obtain
---
 .../science/math/wxmaxima/default.nix          | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/math/wxmaxima/default.nix b/pkgs/applications/science/math/wxmaxima/default.nix
index 2000a1e51170..ebbe55b10d30 100644
--- a/pkgs/applications/science/math/wxmaxima/default.nix
+++ b/pkgs/applications/science/math/wxmaxima/default.nix
@@ -1,17 +1,25 @@
-{ stdenv, fetchurl, maxima, wxGTK, makeWrapper }:
+{ stdenv, fetchFromGitHub, maxima, wxGTK, makeWrapper, autoconf, automake, texinfo, gettext }:
 
 let
   name    = "wxmaxima";
-  version = "15.04.0";
+  version = "16.04.2";
 in
 stdenv.mkDerivation {
   name = "${name}-${version}";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/${name}/wxMaxima/${version}/wxmaxima-${version}.tar.gz";
-    sha256 = "1fm47ah4aw5qdjqhkz67w5fwhy8yfffa5z896crp0d3hk2bh4180";
+  src = fetchFromGitHub {
+    owner = "andrejv";
+    repo = "wxmaxima";
+    rev = "Version-${version}";
+    sha256 = "1sx1q4xgiz3v33s3960ki2d6c0daskxh6v2s26ihxqbf1awvhsgi";
   };
 
+  preConfigure = ''
+    ./bootstrap
+  '';
+
+  nativeBuildInputs = [ autoconf automake texinfo gettext ];
+
   buildInputs = [wxGTK maxima makeWrapper];
 
   postInstall = ''
