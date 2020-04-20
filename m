From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] split dependencies between php and rtorrent
Date: Mon, 20 Apr 2020 14:12:25 +0000
Message-ID: <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613/commits/f1408f7a39b83d565fb4319c9165bb2bf0dc0c4d
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index f1055f8c776d..63829f98a7c2 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -5,7 +5,7 @@ with lib;
 let
   cfg = config.services.rutorrent;
 
-  pluginDependencies = with pkgs; {
+  rtorrentPluginDependencies = with pkgs; {
     _task = [ procps ];
     unpack = [ unzip unrar ];
     rss = [ curl ];
@@ -14,7 +14,11 @@ let
     screenshots = [ ffmpeg ];
   };
 
-  getPluginDependencies = concatMap (p: attrByPath [ p ] [] pluginDependencies);
+  phpPluginDependencies = with pkgs; {
+    _cloudflare = [ python3 ];
+  };
+
+  getPluginDependencies = dependencies: concatMap (p: attrByPath [ p ] [] dependencies);
 
 in {
   options = {
@@ -128,7 +132,7 @@ in {
 
       systemd = {
         services = {
-          rtorrent.path = getPluginDependencies cfg.plugins;
+          rtorrent.path = getPluginDependencies rtorrentPluginDependencies cfg.plugins;
           rutorrent-setup = let
             rutorrentConfig = pkgs.writeText "rutorrent-config.php" ''
               <?php
@@ -247,6 +251,7 @@ in {
                 "listen.owner" = config.services.nginx.user;
                 "listen.group" = config.services.nginx.group;
               } // cfg.poolSettings;
+              phpEnv.PATH = lib.makeBinPath (getPluginDependencies phpPluginDependencies cfg.plugins);
             };
           };
 
