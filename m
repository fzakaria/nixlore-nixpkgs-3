From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/55] vms module: allow empty shared/persist options
Date: Sat, 10 Feb 2018 22:15:17 +0000
Message-ID: <34823.patch.9b4973b8e865@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/9b4973b8e865770557eda93e845cdb944211d9cd
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index bde28bba69c8..c31e4112cfe1 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -33,6 +33,7 @@ let
 
       persistent = mkOption {
         type = with types; listOf str;
+        default = [];
         description =
           ''
             List of paths to make persistent across reboots of the VM. Please
@@ -184,8 +185,10 @@ let
       persist="${cfg.persistPath}/${name}"
 
       # Generate paths
-      mkdir -p "$store" "$persist" "${cfg.imagesPath}" "${cfg.consolePath}/${name}"
-      mkdir -p ${concatStringsSep " " (map (x: "\"$persist" + x + "\"") mcfg.persistent)}
+      mkdir -p \
+        "$store" "$persist" "${cfg.imagesPath}" \
+        "${cfg.consolePath}/${name}" \
+        ${concatStringsSep " " (map (x: "\"$persist" + x + "\"") mcfg.persistent)}
 
       # Regenerate store
       for path in $(ls "$store"); do
@@ -203,6 +206,7 @@ let
         else
           touch "$npath"
         fi
+        # TODO: switch from spamming bind-mounts to some FUSE-based "filesystem firewall"?
         ${pkgs.busybox}/bin/mount --bind "$path" "$npath"
       done
 
