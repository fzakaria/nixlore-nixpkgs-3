From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] apparmor: 2.9.1 -> 2.10
Date: Mon, 20 Jul 2015 06:36:53 +0000
Message-ID: <8897.patch.1dd8dd4ca8c8@nixpkgs.nixlore.dev>
In-Reply-To: <8897@nixpkgs.nixlore.dev>
References: <8897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8897/commits/1dd8dd4ca8c86f9b3b8b14783dd3390e6b239ef5
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An incremental release, including several fixes to the parser, library, and
userspace management tools. See [1] for a comprehensive changelog.

[1]: http://wiki.apparmor.net/index.php/ReleaseNotes_2_10
---
 pkgs/os-specific/linux/apparmor/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index f69eafae7eaa..d770314ee687 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -3,9 +3,8 @@
 }:
 
 let
-  apparmor-series = "2.9";
-  apparmor-patchver = "1";
-  apparmor-version = "${apparmor-series}.${apparmor-patchver}";
+  apparmor-series = "2.10";
+  apparmor-version = apparmor-series;
 
   apparmor-meta = component: with stdenv.lib; {
     homepage = http://apparmor.net/;
@@ -17,7 +16,7 @@ let
 
   apparmor-sources = fetchurl {
     url = "https://launchpad.net/apparmor/${apparmor-series}/${apparmor-version}/+download/apparmor-${apparmor-version}.tar.gz";
-    sha256 = "08ha7aigl40vm80f742rljcckdpfpw1s8g4yii1ysabcqcj8ffx6";
+    sha256 = "1x06qmmbha9krx7880pxj2k3l8fxy3nm945xjjv735m2ax1243jd";
   };
 
   prePatchCommon = ''
