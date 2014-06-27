From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stage-2-init: add systemdFlags option
Date: Fri, 27 Jun 2014 09:05:32 +0000
Message-ID: <3105.patch.d6b5ead696bb@nixpkgs.nixlore.dev>
In-Reply-To: <3105@nixpkgs.nixlore.dev>
References: <3105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3105/commits/d6b5ead696bbdfc9a28ecf0de3b34423d6d08ba5
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-2-init.sh |  2 +-
 nixos/modules/system/boot/stage-2.nix     | 11 ++++++++++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index eff2fb583bab..3bdb83e2e938 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -186,4 +186,4 @@ echo "starting systemd..."
 PATH=/run/current-system/systemd/lib/systemd \
     MODULE_DIR=/run/booted-system/kernel-modules/lib/modules \
     LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive \
-    exec systemd --log-target=journal # --log-level=debug --log-target=console --crash-shell
+    exec systemd @systemdFlags@
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index f53c3b8b8e70..eca048c826aa 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -17,7 +17,7 @@ let
     src = ./stage-2-init.sh;
     shellDebug = "${pkgs.bashInteractive}/bin/bash";
     isExecutable = true;
-    inherit (config.boot) devShmSize runSize cleanTmpDir;
+    inherit (config.boot) devShmSize runSize cleanTmpDir systemdFlags;
     inherit (config.nix) readOnlyStore;
     inherit (config.networking) useHostResolvConf;
     ttyGid = config.ids.gids.tty;
@@ -51,6 +51,15 @@ in
         '';
       };
 
+      systemdFlags = mkOption {
+        default = "--log-target=journal";
+        example = "--log-level=debug --log-target=console --crash-shell";
+        type = types.str;
+        description = ''
+          Flags passed to systemd command.
+        '';
+      };
+
       devSize = mkOption {
         default = "5%";
         example = "32m";
