From: "makefu" <makefu@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opentracker: 2014-08-03 -> 2016-10-02
Date: Mon, 03 Oct 2016 17:51:33 +0000
Message-ID: <19204.patch.96dddd0b571a@nixpkgs.nixlore.dev>
In-Reply-To: <19204@nixpkgs.nixlore.dev>
References: <19204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19204/commits/96dddd0b571a75a3091325bf2a1370153140623e
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* change git url to new official repo
* add sample configuration to package
* use licenses.beerware
* add maintainer
---
 .../networking/p2p/opentracker/default.nix    | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
index 52378bac55ed..e6d7bb7040fe 100644
--- a/pkgs/applications/networking/p2p/opentracker/default.nix
+++ b/pkgs/applications/networking/p2p/opentracker/default.nix
@@ -1,24 +1,27 @@
 { stdenv, fetchgit, libowfat, zlib }:
 
 stdenv.mkDerivation {
-  name = "opentracker-2014-08-03";
+  name = "opentracker-2016-10-02";
+
   src = fetchgit {
-    url = "https://github.com/masroore/opentracker.git";
-    rev = "9a26b3d203755577879315ecc2b515d0e22793cb";
-    sha256 = "1ayj3j9jv6h26jfhw93wcw7lvhwyfnc20kkicvskalwzw51mpsz8";
+    url = "git://erdgeist.org/opentracker";
+    rev = "0ebc0ed6a3e3b7acc9f9e338cc23cea5f4f22f61";
+    sha256 = "0qi0a8fygjwgs3yacramfn53jdabfgrlzid7q597x9lr94anfpyl";
   };
   
   buildInputs = [ libowfat zlib ];
   
   installPhase = ''
-    mkdir -p $out/bin
+    mkdir -p $out/bin $out/share/doc
     cp opentracker $out/bin
+    cp opentracker.conf.sample $out/share/doc
   '';
   
   meta = with stdenv.lib; {
-    homepage = https://github.com/masroore/opentracker;
-    license = "beer-ware";
+    homepage = https://erdgeist.org/arts/software/opentracker/;
+    license = licenses.beerware;
     platforms = platforms.linux;
-    description = "Bittorrent tracker project aiminf for minimal resource usage and is intended to run at your wlan router";
+    description = "Bittorrent tracker project which aims for minimal resource usage and is intended to run at your wlan router";
+    maintainers = with maintainers; [ makefu ];
   };
 }
