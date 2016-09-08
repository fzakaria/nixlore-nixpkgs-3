From: "Richard Zetterberg" <richard.zetterberg@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: 2.1.0 -> 2.1.2
Date: Thu, 08 Sep 2016 12:30:21 +0000
Message-ID: <18434.patch.68777090e509@nixpkgs.nixlore.dev>
In-Reply-To: <18434@nixpkgs.nixlore.dev>
References: <18434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18434/commits/68777090e5090f6abffb1c5c6dd5e539de17883d
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/slack/default.nix          | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
index 669ab7d3beda..64911271f5e5 100644
--- a/pkgs/applications/networking/instant-messengers/slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack/default.nix
@@ -4,7 +4,7 @@
 
 let
 
-  version = "2.1.0";
+  version = "2.1.2";
 
   rpath = stdenv.lib.makeLibraryPath [
     alsaLib
@@ -36,13 +36,14 @@ let
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
+    xorg.libXScrnSaver
   ] + ":${stdenv.cc.cc.lib}/lib64";
 
   src =
     if stdenv.system == "x86_64-linux" then
       fetchurl {
         url = "https://slack-ssb-updates.global.ssl.fastly.net/linux_releases/slack-desktop-${version}-amd64.deb";
-        sha256 = "0p9ffcy3xva1jwaafw4kw424687838s6cn5dh82ncvcr1pnyk63b";
+        sha256 = "0bmz9d0p6676lzl4qxy6xmcampr2ilkc0mhh67860kcxjaz6sms6";
       }
     else
       throw "Slack is not supported on ${stdenv.system}";
