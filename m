From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] Set stricter permissions on /nix/store
Date: Mon, 02 Mar 2015 08:17:55 +0000
Message-ID: <6626.patch.066758758e7c@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/066758758e7c0768ff8da51d208cdae0f33b368c
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixbld group doesn't need read permission, it only needs write and
execute permission.
---
 nixos/modules/installer/tools/nixos-install.sh | 2 +-
 nixos/modules/system/boot/stage-2-init.sh      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index 9dfc322b9f74..d138f16926cf 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -127,7 +127,7 @@ mkdir -m 0755 -p \
     $mountPoint/nix/var/nix/db \
     $mountPoint/nix/var/log/nix/drvs
 
-mkdir -m 1775 -p $mountPoint/nix/store
+mkdir -m 1735 -p $mountPoint/nix/store
 chown root:nixbld $mountPoint/nix/store
 
 
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index 3762bda94a5c..3a8b46e3c39a 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -51,7 +51,7 @@ echo "booting system configuration $systemConfig" > /dev/kmsg
 # the Nix store.  Note that we can't use "chown root:nixbld" here
 # because users/groups might not exist yet.
 chown 0:30000 /nix/store
-chmod 1775 /nix/store
+chmod 1735 /nix/store
 if [ -n "@readOnlyStore@" ]; then
     if ! readonly-mountpoint /nix/store; then
         mount --bind /nix/store /nix/store
