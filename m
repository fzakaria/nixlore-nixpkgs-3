From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] kbfs service: Various improvements
Date: Mon, 08 May 2017 08:01:28 +0000
Message-ID: <25610.patch.90c0f767630a@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610/commits/90c0f767630a3637b01d324ea8e9f4353be321c5
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kbfs service: Use `%h/keybase` as the default mountpoint

kbfs service: remove createMountPoint opt & move pre/post steps to serviceConfig

kbfs service: Remove package option

kbfs service: Add `after = keybase.service` to systemd unit

kbfs service: Use private tmp

keybase service: Remove package option

keybase service: Use private tmp

kbfs service: Fix `PrivateTmp` indentation
---
 .../services/network-filesystems/kbfs.nix     | 32 ++++---------------
 nixos/modules/services/networking/keybase.nix | 13 ++------
 2 files changed, 10 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
index 6b8af9674640..cf1d7617cca6 100644
--- a/nixos/modules/services/network-filesystems/kbfs.nix
+++ b/nixos/modules/services/network-filesystems/kbfs.nix
@@ -19,27 +19,11 @@ in {
 
       mountPoint = mkOption {
         type = types.str;
-        default = "/keybase";
-        example = "/home/user/keybase";
+        default = "%h/keybase";
+        example = "/keybase";
         description = "Mountpoint for the Keybase filesystem.";
       };
 
-      createMountPoint = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether to create the mount point directory at startup time.
-        '';
-      };
-
-      package = mkOption {
-        type = types.package;
-        default = pkgs.kbfs;
-        defaultText = "pkgs.kbfs";
-        example = literalExample "pkgs.kbfs";
-        description = "Keybase filesystem derivation to use.";
-      };
-
       extraFlags = mkOption {
         type = types.listOf types.str;
         default = [];
@@ -62,19 +46,17 @@ in {
     systemd.user.services.kbfs = {
       description = "Keybase File System";
       requires = [ "keybase.service" ];
+      after = [ "keybase.service" ];
       path = [ "/run/wrappers" ];
-      preStart = ''
-      ${optionalString cfg.createMountPoint
-      "test -d ${cfg.mountPoint} || mkdir -p ${cfg.mountPoint}"
-      }'';
-      postStop = "fusermount -u ${cfg.mountPoint}";
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/kbfsfuse ${toString cfg.extraFlags} ${cfg.mountPoint}";
+        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p ${cfg.mountPoint}";
+        ExecStart = "${pkgs.kbfs}/bin/kbfsfuse ${toString cfg.extraFlags} ${cfg.mountPoint}";
+        ExecStopPost = "/run/wrappers/bin/fusermount -u ${cfg.mountPoint}";
         Restart = "on-failure";
+        PrivateTmp = true;
       };
     };
 
-    environment.systemPackages = [ cfg.package ];
     services.keybase.enable = true;
   };
 }
diff --git a/nixos/modules/services/networking/keybase.nix b/nixos/modules/services/networking/keybase.nix
index 52cdca84c430..ca5c279ac6f0 100644
--- a/nixos/modules/services/networking/keybase.nix
+++ b/nixos/modules/services/networking/keybase.nix
@@ -17,14 +17,6 @@ in {
         description = "Whether to start the Keybase service.";
       };
 
-      package = mkOption {
-        type = types.package;
-        default = pkgs.keybase;
-        defaultText = "pkgs.keybase";
-        example = literalExample "pkgs.keybase";
-        description = "Keybase derivation to use.";
-      };
-
     };
   };
 
@@ -36,12 +28,13 @@ in {
       description = "Keybase service";
       serviceConfig = {
         ExecStart = ''
-          ${cfg.package}/bin/keybase service --auto-forked
+          ${pkgs.keybase}/bin/keybase service
         '';
         Restart = "on-failure";
+        PrivateTmp = true;
       };
     };
 
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [ pkgs.keybase ];
   };
 }
