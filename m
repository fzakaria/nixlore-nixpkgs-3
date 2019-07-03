From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] system.autoUpgrade: Better documentation and readability
Date: Wed, 03 Jul 2019 22:01:24 +0000
Message-ID: <64267.patch.4b5c00fff931@nixpkgs.nixlore.dev>
In-Reply-To: <64267@nixpkgs.nixlore.dev>
References: <64267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64267/commits/4b5c00fff93156ec3bd721705b92321c8c7949f5
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 38 +++++++++++++---------------
 1 file changed, 17 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 6608021ecfe6..18753ae0c1ae 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -57,9 +57,9 @@ let cfg = config.system.autoUpgrade; in
         default = false;
         type = types.bool;
         description = ''
-          Shall the system be rebooted if the new configuration
-          uses a different kernel, kernel modules or initrd
-          than the booted system?
+          Reboot the system into the new generation instead of a switch
+          if the new generation uses a different kernel, kernel modules
+          or initrd than the booted system.
         '';
       };
 
@@ -90,24 +90,20 @@ let cfg = config.system.autoUpgrade; in
 
       path = [ pkgs.coreutils pkgs.gnutar pkgs.xz.bin pkgs.gitMinimal config.nix.package.out ];
 
-      script = ''
-        ${lib.optionalString cfg.allowReboot ''
-          set -euo pipefail
-          T=$(mktemp -d)
-          cd "$T"
-          ${config.system.build.nixos-rebuild}/bin/nixos-rebuild build ${toString cfg.flags}
-          booted="$(readlink /run/booted-system/{initrd,kernel,kernel-modules})"
-          built="$(readlink result/{initrd,kernel,kernel-modules})"
-          cd /tmp
-          rm -rf "$T"
-          if [ "$booted" = "$built" ]; then
-            ${config.system.build.nixos-rebuild}/bin/nixos-rebuild switch ${toString cfg.flags}
-          else
-            ${config.system.build.nixos-rebuild}/bin/nixos-rebuild boot ${toString cfg.flags}
-            /run/current-system/sw/bin/shutdown -r +1
-          fi
-          ''}
-          ${lib.optionalString (!cfg.allowReboot) "${config.system.build.nixos-rebuild}/bin/nixos-rebuild switch ${toString cfg.flags}"}
+      script = let
+          nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
+        in
+        if cfg.allowReboot then ''
+            ${nixos-rebuild} boot ${toString cfg.flags}
+            booted="$(readlink /run/booted-system/{initrd,kernel,kernel-modules})"
+            built="$(readlink /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
+            if [ "$booted" = "$built" ]; then
+              ${nixos-rebuild} switch ${toString cfg.flags}
+            else
+              /run/current-system/sw/bin/shutdown -r +1
+            fi
+          '' else ''
+            ${nixos-rebuild} switch ${toString cfg.flags}
         '';
 
       startAt = cfg.dates;
