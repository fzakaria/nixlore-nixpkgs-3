From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/userborn: unmount the password files before the legacy import
Date: Sat, 21 Nov 2026 12:05:36 +0000
Message-ID: <591255.patch.76e0ad170c26@nixpkgs.nixlore.dev>
In-Reply-To: <591255@nixpkgs.nixlore.dev>
References: <591255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591255/commits/76e0ad170c26dcf4f9791a2a3edc108204db504d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With immutable users, userborn bind-mounts the password files
read-only over their source in passwordFilesLocation. Moving the
import marker makes the legacy import run once more on systems that
already migrated, and during a switch it would then hit those
read-only files and fail.
---
 nixos/modules/services/system/userborn.nix | 14 ++++++++------
 nixos/tests/userborn-migration.nix         | 20 ++++++++++++++++++++
 2 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 507da302a01d..8c8cdd959f84 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -69,6 +69,12 @@ let
     "subuid"
     "subgid"
   ];
+  # Make the source files writable, userborn bind-mounts them read-only.
+  unmountPasswordFiles = lib.mkIf (!userCfg.mutableUsers) (
+    lib.map (file: "-${pkgs.util-linux}/bin/umount ${cfg.passwordFilesLocation}/${file}") (
+      passwordFiles ++ subIdFiles
+    )
+  );
 
 in
 {
@@ -197,6 +203,7 @@ in
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = true;
+          ExecStartPre = unmountPasswordFiles;
           ExecStart = "${lib.getExe pkgs.userborn-import-legacy} --nogroup-gid ${toString config.ids.gids.nogroup} ${cfg.passwordFilesLocation}";
         };
       };
@@ -244,12 +251,7 @@ in
               "${pkgs.coreutils}/bin/mkdir -p ${cfg.passwordFilesLocation}"
             ])
 
-            # Make the source files writable before executing userborn.
-            (lib.mkIf (!userCfg.mutableUsers) (
-              lib.map (file: "-${pkgs.util-linux}/bin/umount ${cfg.passwordFilesLocation}/${file}") (
-                passwordFiles ++ subIdFiles
-              )
-            ))
+            unmountPasswordFiles
           ];
 
           ExecStartPost =
diff --git a/nixos/tests/userborn-migration.nix b/nixos/tests/userborn-migration.nix
index ff90d20d3cbc..b8c49c128697 100644
--- a/nixos/tests/userborn-migration.nix
+++ b/nixos/tests/userborn-migration.nix
@@ -55,6 +55,14 @@
         services.userborn.importLegacyState = false;
         users.users.intruder.enable = true;
       };
+
+      # userborn bind-mounts the password files read-only.
+      userborn-immutable.configuration = {
+        services.userborn.enable = lib.mkForce true;
+        users.mutableUsers = lib.mkForce false;
+        users.allowNoPasswordLogin = true;
+        users.users.intruder.enable = true;
+      };
     };
   };
 
@@ -158,5 +166,17 @@
       with subtest("legacy import service can be excluded"):
           switch("userborn-without-import")
           machine.fail("systemctl cat userborn-import-legacy.service")
+
+      with subtest("legacy import reruns over read-only password files"):
+          switch("userborn-immutable")
+          machine.succeed("findmnt --noheadings --options ro /etc/group")
+          machine.succeed(
+              "sed -i 's/^{/{\"phantom\":4242,/' /var/lib/nixos/gid-map",
+              "rm /etc/previous-userborn.json",
+          )
+          machine.succeed("systemctl restart userborn-import-legacy.service")
+          machine.wait_for_unit("userborn.service")
+          t.assertEqual(machine.succeed("getent group phantom").strip(), "phantom:x:4242:")
+          machine.succeed("findmnt --noheadings --options ro /etc/group")
     '';
 }
