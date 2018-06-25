From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rambox: fix build
Date: Mon, 25 Jun 2018 16:45:58 +0000
Message-ID: <42577.patch.485fa5cdc9d3@nixpkgs.nixlore.dev>
In-Reply-To: <42577@nixpkgs.nixlore.dev>
References: <42577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42577/commits/485fa5cdc9d35fe8b296b450159afb7f4203005c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/rambox/bare.nix        |  5 ++---
 .../instant-messengers/rambox/default.nix     |  5 ++---
 .../rambox/disable-tooltips.patch             | 19 -------------------
 .../instant-messengers/rambox/sencha/bare.nix |  2 +-
 4 files changed, 5 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/rambox/disable-tooltips.patch

diff --git a/pkgs/applications/networking/instant-messengers/rambox/bare.nix b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
index 49cd81ac923c..334c50814d78 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/bare.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, fetchNodeModules, nodejs-8_x, ruby, sencha
-, auth0ClientID, auth0Domain, disableTooltips }:
+, auth0ClientID, auth0Domain }:
 
 stdenv.mkDerivation rec {
   name = "rambox-bare-${version}";
@@ -21,8 +21,7 @@ stdenv.mkDerivation rec {
     sha256 = "1v7zwp8vs2pgy04qi92lvnxgfwkyxbid04lab8925wg1pvm2pk3k";
   };
 
-  patches = [ ./isDev.patch ]
-    ++ stdenv.lib.optionals disableTooltips [ ./disable-tooltips.patch ];
+  patches = [ ./isDev.patch ];
 
   configurePhase = ''
     echo 'var auth0Cfg = { clientID: "${auth0ClientID}", domain: "${auth0Domain}" };' > env.js
diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
index a601db8c8da5..b6e9c9210251 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/default.nix
@@ -1,14 +1,13 @@
 { stdenv, newScope, makeWrapper, electron, xdg_utils, makeDesktopItem
 , auth0ClientID ? "0spuNKfIGeLAQ_Iki9t3fGxbfJl3k8SU"
-, auth0Domain ? "nixpkgs.auth0.com"
-, disableTooltips ? false }:
+, auth0Domain ? "nixpkgs.auth0.com" }:
 
 let
   callPackage = newScope self;
   self = {
     fetchNodeModules = callPackage ./fetchNodeModules.nix {};
     rambox-bare = callPackage ./bare.nix {
-      inherit auth0ClientID auth0Domain disableTooltips;
+      inherit auth0ClientID auth0Domain;
     };
     sencha = callPackage ./sencha {};
   };
diff --git a/pkgs/applications/networking/instant-messengers/rambox/disable-tooltips.patch b/pkgs/applications/networking/instant-messengers/rambox/disable-tooltips.patch
deleted file mode 100644
index 5ddaa9d51771..000000000000
--- a/pkgs/applications/networking/instant-messengers/rambox/disable-tooltips.patch
+++ /dev/null
@@ -1,19 +0,0 @@
---- index.html.orig	2017-12-16 20:06:03.401298402 +0300
-+++ ./index.html	2017-12-16 20:06:21.474484436 +0300
-@@ -43,14 +43,14 @@
- 	<!--- Localization -->
- 
- 	<!--- Tooltip player -->
--	<script type='text/javascript'>
-+	<!--<script type='text/javascript'>
- 	    (function(d, s){
- 			var t = d.createElement(s), e = d.getElementsByTagName(s)[0];
- 			t.type = "text/javascript"; e.parentNode.insertBefore(t, e);
- 			t.async = "async";
- 			t.src = "https://cdn.tooltip.io/static/player.js?apiKey=sEF8shc4KSuqtHMx0ztmTFdcrQO0cAVpszZ9Y8hLfQ2";
- 		})(document, "script");
--	</script>
-+	</script>-->
- 	<!--- Tooltip player -->
- </head>
- <body>
diff --git a/pkgs/applications/networking/instant-messengers/rambox/sencha/bare.nix b/pkgs/applications/networking/instant-messengers/rambox/sencha/bare.nix
index 46157178fc1a..ca82f30e2d1f 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/sencha/bare.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/sencha/bare.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, gzip, which, unzip, jdk }:
 
 let
-  version = "6.5.3";
+  version = "6.5.3.6";
   srcs = {
     i686-linux = fetchurl {
       url = "https://cdn.sencha.com/cmd/${version}/no-jre/SenchaCmd-${version}-linux-i386.sh.zip";
