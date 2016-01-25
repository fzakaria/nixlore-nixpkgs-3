From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: make ctrl-alt-del target configurable.
Date: Mon, 25 Jan 2016 17:28:32 +0000
Message-ID: <12612.patch.ed016c3e1519@nixpkgs.nixlore.dev>
In-Reply-To: <12612@nixpkgs.nixlore.dev>
References: <12612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12612/commits/ed016c3e1519b0be6871601f6004c4fa00b59478
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently only allow upstream's default of "reboot.target" due to the
way the symlinks are initialized. I made this configurable similar to the
default unit.
---
 nixos/modules/system/boot/systemd-lib.nix | 2 ++
 nixos/modules/system/boot/systemd.nix     | 8 ++++++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd-lib.nix b/nixos/modules/system/boot/systemd-lib.nix
index 8acaa5212f5f..42a817469973 100644
--- a/nixos/modules/system/boot/systemd-lib.nix
+++ b/nixos/modules/system/boot/systemd-lib.nix
@@ -177,6 +177,8 @@ rec {
         # Stupid misc. symlinks.
         ln -s ${cfg.defaultUnit} $out/default.target
 
+        ln -s ${cfg.ctrl-alt-del} $out/ctrl-alt-del.target
+
         ln -s rescue.target $out/kbrequest.target
 
         mkdir -p $out/getty.target.wants/
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c5ee95f4c9a4..08de0ad4ce7d 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -120,7 +120,6 @@ let
       "systemd-poweroff.service"
       "halt.target"
       "systemd-halt.service"
-      "ctrl-alt-del.target"
       "shutdown.target"
       "umount.target"
       "final.target"
@@ -161,7 +160,6 @@ let
       "systemd-localed.service"
       "systemd-hostnamed.service"
     ]
-
     ++ cfg.additionalUpstreamSystemUnits;
 
   upstreamSystemWants =
@@ -477,6 +475,12 @@ in
       description = "Default unit started when the system boots.";
     };
 
+    systemd.ctrl-alt-del = mkOption {
+      default = "reboot.target";
+      type = types.str;
+      description = "Target that should be started when Ctrl-Alt-Delete is pressed.";
+    };
+
     systemd.globalEnvironment = mkOption {
       type = types.attrs;
       default = {};
