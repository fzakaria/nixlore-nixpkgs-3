From: "Marti Serra" <marti.serra.coscollano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Modified modules/services/torrent/mldonkey.nix to use mkEnableOption.
Date: Sun, 03 May 2015 13:27:46 +0000
Message-ID: <7674.patch.2bdc3c4c6728@nixpkgs.nixlore.dev>
In-Reply-To: <7674@nixpkgs.nixlore.dev>
References: <7674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7674/commits/2bdc3c4c67284ca2455407d343a6a6ea16db28ed
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/mldonkey.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/nixos/modules/services/torrent/mldonkey.nix b/nixos/modules/services/torrent/mldonkey.nix
index c3ef2e7b05a1..38719e248372 100644
--- a/nixos/modules/services/torrent/mldonkey.nix
+++ b/nixos/modules/services/torrent/mldonkey.nix
@@ -13,18 +13,7 @@
     options = {
       services.mldonkey = {
       
-        enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            If enabled, run mldonkey, a multi-platform multi-network 
-            peer-to-peer client, as a daemon.
-            
-            Mldonkey daemon can be controlled via telnet ( 127.0.0.1:4000 
-            by default), the WebUI (127.0.0.1:4080 by default) or via an 
-            external GUI.
-        '';
-        };
+        enable = mkEnableOption "mldonkey daemon";
                
         allowedIps = mkOption {
           type = types.str;
