From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bluemix-cli: fix installation
Date: Mon, 07 May 2018 22:09:28 +0000
Message-ID: <40147.patch.72c71960bf0a@nixpkgs.nixlore.dev>
In-Reply-To: <40147@nixpkgs.nixlore.dev>
References: <40147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40147/commits/72c71960bf0aa0c4380fa3b6fc0b52ecf024e329
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/bluemix-cli/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/admin/bluemix-cli/default.nix b/pkgs/tools/admin/bluemix-cli/default.nix
index 4ddbd7f6b4d1..058b8b60a4b1 100644
--- a/pkgs/tools/admin/bluemix-cli/default.nix
+++ b/pkgs/tools/admin/bluemix-cli/default.nix
@@ -1,20 +1,17 @@
-{ lib, stdenv, fetchzip }:
+{ lib, stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
   name = "bluemix-cli-${version}";
   version = "0.6.6";
 
-  src = fetchzip {
-    url    = "https://clis.ng.bluemix.net/download/bluemix-cli/${version}/linux64";
-    sha256 = "1h3zh8x9681y2ag1wqp003kxlkf1qjnihh3h98wrbmr7f35rmp1x";
+  src = fetchurl {
+    name = "linux64.tar.gz";
+    url = "https://clis.ng.bluemix.net/download/bluemix-cli/${version}/linux64";
+    sha256 = "1swjawc4szqrl0wgjcb4na1hbxylaqp2mp53lxsbfbk1db0c3y85";
   };
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp bin/bluemix $out/bin
-    cp bin/bluemix-analytics $out/bin
-    cp bin/cfcli/cf $out/bin
-    chmod 0755 $out/bin/*
+    install -m755 -D --target $out/bin bin/bluemix bin/bluemix-analytics bin/cfcli/cf
   '';
 
   meta = with lib; {
