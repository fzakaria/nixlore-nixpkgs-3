From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/module/deluge: fix directory ownership.
Date: Sat, 31 Aug 2019 22:03:53 +0000
Message-ID: <67852.patch.cb53bef1381a@nixpkgs.nixlore.dev>
In-Reply-To: <67852@nixpkgs.nixlore.dev>
References: <67852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67852/commits/cb53bef1381ac123b2a39a3917974f9dd46ad494
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes nixos/tests/deluge.nix test.

The pre-script was failing with 'Permission denied' errors. I have tracked it
down to the unusual permissions on /var/lib/deluge/.config directory tree.
Additionally errors of form "Detected unsafe path transition xxx → yyy during
canonicalization of zzz" were printed by systemd. This makes it work.
---
 nixos/modules/services/torrent/deluge.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
index 48ec4d692e2f..449b70c12f0c 100644
--- a/nixos/modules/services/torrent/deluge.nix
+++ b/nixos/modules/services/torrent/deluge.nix
@@ -15,7 +15,21 @@ let
   configFile = pkgs.writeText "core.conf" (builtins.toJSON cfg.config);
   declarativeLockFile = "${configDir}/.declarative";
 
+  mkDelugeDir = dir: ''
+    mkdir -p '${dir}'
+    chmod 0770 '${dir}' || true
+    chown ${cfg.user}:${cfg.group} '${dir}' || true
+  '';
+
   preStart = if cfg.declarative then ''
+    mkdir -p '${configDir}'
+    chmod 0770 '${configDir}'
+    chown ${cfg.user}:${cfg.group} '${configDir}'
+
+    ${optionalString (cfg.config ? "download_location") (mkDelugeDir cfg.config.download_location)}
+    ${optionalString (cfg.config ? "torrentfiles_location") (mkDelugeDir cfg.config.torrentfiles_location)}
+    ${optionalString (cfg.config ? "move_completed_path") (mkDelugeDir cfg.config.move_completed_path)}
+
     if [ -e ${declarativeLockFile} ]; then
       # Was declarative before, no need to back up anything
       ln -sf ${configFile} ${configDir}/core.conf
@@ -173,14 +187,6 @@ in {
     # Provide a default set of `extraPackages`.
     services.deluge.extraPackages = with pkgs; [ unzip gnutar xz p7zip bzip2 ];
 
-    systemd.tmpfiles.rules = [ "d '${configDir}' 0770 ${cfg.user} ${cfg.group}" ]
-    ++ optional (cfg.config ? "download_location")
-      "d '${cfg.config.download_location}' 0770 ${cfg.user} ${cfg.group}"
-    ++ optional (cfg.config ? "torrentfiles_location")
-      "d '${cfg.config.torrentfiles_location}' 0770 ${cfg.user} ${cfg.group}"
-    ++ optional (cfg.config ? "move_completed_path")
-      "d '${cfg.config.move_completed_path}' 0770 ${cfg.user} ${cfg.group}";
-
     systemd.services.deluged = {
       after = [ "network.target" ];
       description = "Deluge BitTorrent Daemon";
