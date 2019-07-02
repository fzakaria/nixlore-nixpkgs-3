From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/deluge: Add extractor dependencies.
Date: Tue, 02 Jul 2019 07:21:37 +0000
Message-ID: <64112.patch.16c394fe0f46@nixpkgs.nixlore.dev>
In-Reply-To: <64112@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112/commits/16c394fe0f46935a4065a5a1ed43ef1cabd5840a
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the "Extractor" plugin dependencies to the PATH of the
`deluged` service.
---
 nixos/modules/services/torrent/deluge.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
index f2e0c4a89dd6..48ec4d692e2f 100644
--- a/nixos/modules/services/torrent/deluge.nix
+++ b/nixos/modules/services/torrent/deluge.nix
@@ -134,6 +134,16 @@ in {
             Group under which deluge runs.
           '';
         };
+
+        extraPackages = mkOption {
+          type = types.listOf types.package;
+          default = [];
+          description = ''
+            Extra packages available at runtime to enable Deluge's plugins. For example,
+            extraction utilities are required for the built-in "Extractor" plugin.
+            This always contains unzip, gnutar, xz, p7zip and bzip2.
+          '';
+        };
       };
 
       deluge.web = {
@@ -160,6 +170,9 @@ in {
 
   config = mkIf cfg.enable {
 
+    # Provide a default set of `extraPackages`.
+    services.deluge.extraPackages = with pkgs; [ unzip gnutar xz p7zip bzip2 ];
+
     systemd.tmpfiles.rules = [ "d '${configDir}' 0770 ${cfg.user} ${cfg.group}" ]
     ++ optional (cfg.config ? "download_location")
       "d '${cfg.config.download_location}' 0770 ${cfg.user} ${cfg.group}"
@@ -172,7 +185,7 @@ in {
       after = [ "network.target" ];
       description = "Deluge BitTorrent Daemon";
       wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.deluge ];
+      path = [ pkgs.deluge ] ++ cfg.extraPackages;
       serviceConfig = {
         ExecStart = ''
           ${pkgs.deluge}/bin/deluged \
