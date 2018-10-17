From: "Fionn Langhans" <fionn.langhans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser-bundle-bin: Added download link
Date: Wed, 17 Oct 2018 17:09:45 +0000
Message-ID: <48635.patch.6936adcb5f98@nixpkgs.nixlore.dev>
In-Reply-To: <48635@nixpkgs.nixlore.dev>
References: <48635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48635/commits/6936adcb5f982ce54901a024adb9366585c7b55f
X-GitHub-Login: codefionn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added download link from which you would normally get the binary distribution
---
 .../networking/browsers/tor-browser-bundle-bin/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index 23f0db67e66a..83b41597292e 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -110,6 +110,7 @@ let
   srcs = {
     "x86_64-linux" = fetchurl {
       urls = [
+        "https://www.torproject.org/dist/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
         "https://github.com/TheTorProject/gettorbrowser/releases/download/v${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
         "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
       ];
@@ -118,6 +119,7 @@ let
 
     "i686-linux" = fetchurl {
       urls = [
+        "https://www.torproject.org/dist/torbrowser/${version}/tor-browser-linux32-${version}_${lang}.tar.xz"
         "https://github.com/TheTorProject/gettorbrowser/releases/download/v${version}/tor-browser-linux32-${version}_${lang}.tar.xz"
         "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux32-${version}_${lang}.tar.xz"
       ];
