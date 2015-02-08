From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] Port syncthing to buildGoPackage
Date: Sun, 08 Feb 2015 19:21:32 +0000
Message-ID: <6237.patch.e6e4c867e5f9@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/e6e4c867e5f9a4971a3234c0db2f8be712236673
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/syncthing/default.nix          | 34 +++++++------------
 .../go-modules/generic/default.nix            |  4 +--
 2 files changed, 14 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index e3c8d148ed8d..643100545551 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -1,40 +1,30 @@
-{ stdenv, fetchgit, go }:
+{ lib, fetchgit, goPackages }:
 
-stdenv.mkDerivation rec {
+with goPackages;
+
+buildGoPackage rec {
   name = "syncthing-${version}";
   version = "0.10.21";
-
+  goPackagePath = "github.com/syncthing/syncthing";
   src = fetchgit {
     url = "git://github.com/syncthing/syncthing.git";
     rev = "refs/tags/v${version}";
     sha256 = "60cd8607cf7d2837252680f6c2879aba1f35a2c74a47c2f2ea874d6eed2adaa5";
   };
 
-  buildInputs = [ go ];
-
-  buildPhase = ''
-    mkdir -p "./dependencies/src/github.com/syncthing/syncthing"
-    cp -r internal "./dependencies/src/github.com/syncthing/syncthing"
-
-    export GOPATH="`pwd`/Godeps/_workspace:`pwd`/dependencies"
-
-    go run build.go test
+  subPackages = [ "cmd/syncthing" ];
 
-    mkdir ./bin
+  buildFlagsArray = "-ldflags=-w -X main.Version v${version}";
 
-    go build -o ./bin/syncthing -ldflags "-w -X main.Version v${version}" ./cmd/syncthing
-  '';
+  preBuild = "export GOPATH=$GOPATH:$NIX_BUILD_TOP/go/src/${goPackagePath}/Godeps/_workspace";
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -r ./bin $out
-  '';
+  doCheck = true;
 
   meta = {
     homepage = http://syncthing.net/;
     description = "Replaces Dropbox and BitTorrent Sync with something open, trustworthy and decentralized";
-    license = with stdenv.lib.licenses; mit;
-    maintainers = with stdenv.lib.maintainers; [ matejc ];
-    platforms = with stdenv.lib.platforms; linux;
+    license = with lib.licenses; mit;
+    maintainers = with lib.maintainers; [ matejc ];
+    platforms = with lib.platforms; linux;
   };
 }
diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 8259de05cf16..fcf991f12f28 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -28,12 +28,12 @@ go.stdenv.mkDerivation ( args // {
 
     if [ -n "$subPackages" ] ; then
 	for p in $subPackages ; do
-            go install $makeFlags -p $NIX_BUILD_CORES -v $goPackagePath/$p
+            go install $buildFlags "''${buildFlagsArray[@]}" -p $NIX_BUILD_CORES -v $goPackagePath/$p
 	done
     else
 	find . -type d | while read d; do
             for i in $d/*.go; do
-                go install $makeFlags -p $NIX_BUILD_CORES -v $d
+                go install $buildFlags "''${buildFlagsArray[@]}" -p $NIX_BUILD_CORES -v $d
                 break
 	    done
 	done
