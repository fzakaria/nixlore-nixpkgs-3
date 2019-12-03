From: "nek0" <nek0@nek0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] restya-board: switch to fetchFromGitHub
Date: Tue, 03 Dec 2019 03:24:47 +0000
Message-ID: <74888.patch.e511b63579a1@nixpkgs.nixlore.dev>
In-Reply-To: <74888@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888/commits/e511b63579a1ca5193923f6b9f0f03f29f47f54f
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/web-apps/restya-board/default.nix | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/servers/web-apps/restya-board/default.nix b/pkgs/servers/web-apps/restya-board/default.nix
index 29809b6ae3b5..71fa87a57e12 100644
--- a/pkgs/servers/web-apps/restya-board/default.nix
+++ b/pkgs/servers/web-apps/restya-board/default.nix
@@ -1,15 +1,12 @@
-{ stdenv, fetchurl, unzip }:
+{ stdenv, fetchurl, fetchFromGitHub, unzip }:
 
 let
 
-  hide-card-additional-information = fetchurl {
-    url = "https://github.com/RestyaPlatform/board-apps/releases/download/v1/r_hide_card_additional_informations-v0.1.3.zip";
-    sha256 = "1cp92av7b4nzdgybbqnh9jpkqkjv1rvm98ca96ib4qfsyi9gjrp7";
-  };
-
-  togetherjs = fetchurl {
-    url = "https://github.com/RestyaPlatform/board-apps/releases/download/v1/r_togetherjs-v0.1.3.zip";
-    sha256 = "1p765kbx4wzf6grgy4x3kvczm6jkm1ipl0cvkvyg4dsim07ab0zy";
+  board-apps = fetchFromGitHub {
+    owner = "RestyaPlatform";
+    repo = "board-apps";
+    rev = "v1";
+    sha256 = "038qq0x547xzr9v1sa6cd3pagi2z4sfy80lcjn3qqgp5h39mb02x";
   };
 
 in
@@ -18,24 +15,28 @@ stdenv.mkDerivation rec {
   pname = "restya-board";
   version = "0.6.7";
 
-  src = fetchurl {
-    url = "https://github.com/RestyaPlatform/board/releases/download/v${version}/board-v${version}.zip";
-    sha256 = "07xiakk8fljc79qi80n5945hy2rqrc8kn2i7d49rri2f440wv51i";
+  src = fetchFromGitHub {
+    owner = "RestyaPlatform";
+    repo = "board";
+    rev = "v${version}";
+    sha256 = "0vba8qrg28a5g2ax7xzdp5j2wgl4v7cgasbzhhdji29qjfrldgbf";
   };
 
   nativeBuildInputs = [ unzip ];
 
+  outputs = [ "out" ];
+
   buildCommand = ''
     mkdir $out
-    unzip -d $out $src
+    mkdir -p $out/client/apps
+    cp -r $src/* $out
 
     cd $out
 
     chmod +x $out/server/php/shell/*.sh
 
-    mkdir $out/client/apps
-    unzip -d $out/client/apps ${hide-card-additional-information}
-    unzip -d $out/client/apps ${togetherjs}
+    cp -r ${board-apps}/r_hide_card_id $out/client/apps
+    cp -r ${board-apps}/r_togetherjs $out/client/apps
   '';
 
   meta = with stdenv.lib; {
