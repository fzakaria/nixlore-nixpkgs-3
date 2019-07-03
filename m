From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autoUpgrade: optionally allow rebooting the system on kernel change
Date: Wed, 03 Jul 2019 22:01:23 +0000
Message-ID: <64267.patch.24e1cadc9351@nixpkgs.nixlore.dev>
In-Reply-To: <64267@nixpkgs.nixlore.dev>
References: <64267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64267/commits/24e1cadc9351117aac5d3815b6ede64567aa8352
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 32 +++++++++++++++++++++++++---
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 91f4ae79ee91..6608021ecfe6 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -53,6 +53,16 @@ let cfg = config.system.autoUpgrade; in
         '';
       };
 
+      allowReboot = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Shall the system be rebooted if the new configuration
+          uses a different kernel, kernel modules or initrd
+          than the booted system?
+        '';
+      };
+
     };
 
   };
@@ -78,11 +88,27 @@ let cfg = config.system.autoUpgrade; in
           HOME = "/root";
         } // config.networking.proxy.envVars;
 
-      path = [ pkgs.gnutar pkgs.xz.bin pkgs.gitMinimal config.nix.package.out ];
+      path = [ pkgs.coreutils pkgs.gnutar pkgs.xz.bin pkgs.gitMinimal config.nix.package.out ];
 
       script = ''
-        ${config.system.build.nixos-rebuild}/bin/nixos-rebuild switch ${toString cfg.flags}
-      '';
+        ${lib.optionalString cfg.allowReboot ''
+          set -euo pipefail
+          T=$(mktemp -d)
+          cd "$T"
+          ${config.system.build.nixos-rebuild}/bin/nixos-rebuild build ${toString cfg.flags}
+          booted="$(readlink /run/booted-system/{initrd,kernel,kernel-modules})"
+          built="$(readlink result/{initrd,kernel,kernel-modules})"
+          cd /tmp
+          rm -rf "$T"
+          if [ "$booted" = "$built" ]; then
+            ${config.system.build.nixos-rebuild}/bin/nixos-rebuild switch ${toString cfg.flags}
+          else
+            ${config.system.build.nixos-rebuild}/bin/nixos-rebuild boot ${toString cfg.flags}
+            /run/current-system/sw/bin/shutdown -r +1
+          fi
+          ''}
+          ${lib.optionalString (!cfg.allowReboot) "${config.system.build.nixos-rebuild}/bin/nixos-rebuild switch ${toString cfg.flags}"}
+        '';
 
       startAt = cfg.dates;
     };
