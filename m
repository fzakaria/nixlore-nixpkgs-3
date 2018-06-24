From: "Emmanuel Rosa" <goaway1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/transmission: allow prestart to create dirs
Date: Sun, 24 Jun 2018 20:53:49 +0000
Message-ID: <42537.patch.08e603b10e26@nixpkgs.nixlore.dev>
In-Reply-To: <42537@nixpkgs.nixlore.dev>
References: <42537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42537/commits/08e603b10e26a23204ab104fefdbdfde6ed275df
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change executes the systemd transmission daemon pre-start script as root
so that it's able to create any directories specified in the configuration.

* Directories leading to a directory are created in mode 775 and are owned by root,
  if those directories are missing (changed).
* If the final directory doesn't already exist:
  * Mode set to 770 (unchanged)
  * Ownership and group are changed to `transmission` (changed).

Note that this does not guarantee that the directories are accessible by
transmission. For example, if the `download-dir` is set to `/home/alice/torrents`
the pre-start script will be able to create the directory, but because
`/home/alice` is owned by user `alice` and the mode is 700, transmission
won't be able to access it (since it runs under the user `transmission`).

Closes #41643
---
 nixos/modules/services/torrent/transmission.nix | 9 +++++++--
 nixos/tests/transmission.nix                    | 7 ++++++-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 719eb76f42c2..66bf6f5584d5 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -23,8 +23,12 @@ let
     #!${pkgs.runtimeShell}
     set -ex
     for DIR in ${escapeShellArgs directoriesToManage}; do
-      mkdir -p "$DIR"
-      chmod 770 "$DIR"
+      if [ ! -e $DIR ]
+      then
+        mkdir -p -m 755 "$DIR"
+        chmod 770 "$DIR"
+        chown transmission:transmission "$DIR"
+      fi
     done
     cp -f ${settingsFile} ${settingsDir}/settings.json
   '';
@@ -100,6 +104,7 @@ in
       serviceConfig.ExecStart = "${pkgs.transmission}/bin/transmission-daemon -f --port ${toString config.services.transmission.port}";
       serviceConfig.ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
       serviceConfig.User = "transmission";
+      serviceConfig.PermissionsStartOnly = true;
       # NOTE: transmission has an internal umask that also must be set (in settings.json)
       serviceConfig.UMask = "0002";
     };
diff --git a/nixos/tests/transmission.nix b/nixos/tests/transmission.nix
index f1c238730ebb..c58f595f9983 100644
--- a/nixos/tests/transmission.nix
+++ b/nixos/tests/transmission.nix
@@ -9,7 +9,12 @@ import ./make-test.nix ({ pkgs, ...} : {
 
     networking.firewall.allowedTCPPorts = [ 9091 ];
 
-    services.transmission.enable = true;
+    services.transmission = {
+      enable = true;
+      settings = {
+        download-dir = "/srv/torrents/";
+      };
+    };
   };
 
   testScript =
