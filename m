From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] Use 7.9.0 tarball
Date: Sat, 18 Mar 2017 12:10:11 +0000
Message-ID: <24008.patch.ad88df249c8d@nixpkgs.nixlore.dev>
In-Reply-To: <24008@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008/commits/ad88df249c8d0054106bf680ad5237ce19770276
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
index 8f11fe0afca0..1d9a16656a70 100644
--- a/pkgs/servers/slimserver/default.nix
+++ b/pkgs/servers/slimserver/default.nix
@@ -1,16 +1,14 @@
-{ stdenv, buildPerlPackage, fetchFromGitHub
+{ stdenv, buildPerlPackage, fetchurl
 #, sqlite, expat, mp4v2, flac, spidermonkey_1_8_5, taglib, libexif, curl, ffmpeg, file
 , perl, perlPackages }:
 
 buildPerlPackage rec {
   name = "slimserver-${version}";
-  version = "7.9";
+  version = "7.9.0";
 
-  src = fetchFromGitHub {
-    owner  = "Logitech";
-    repo   = "slimserver";
-    rev    = "095dd886a01e56a1ffe1b2ea31bb290d17c83948";
-    sha256 = "06s945spxh6j4g0l1k6cxpq04011ad4swgqd2in87c86sf6bm445";
+  src = fetchurl {
+    url = "https://github.com/Logitech/slimserver/archive/${version}.tar.gz";
+    sha256 = "07rhqipg7m28x0nqdd83nyzi88dp9cf8rr2pamdyrfcwyp1h1b44";
   };
 
   buildInputs = [
