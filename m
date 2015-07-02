From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NixOS: Make it possible to disable running resolvconf in an activation script.
Date: Thu, 02 Jul 2015 20:21:54 +0000
Message-ID: <8606.patch.f987d2616b49@nixpkgs.nixlore.dev>
In-Reply-To: <8606@nixpkgs.nixlore.dev>
References: <8606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8606/commits/f987d2616b49ed276e4250b3fd46c2483acda14f
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix    | 14 ++++++++++++--
 nixos/modules/system/boot/resolved.nix |  2 ++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index f99cea7d17b1..7161e6b37b85 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -38,6 +38,15 @@ in
         /etc/resolv.conf. This option enables that.
       '';
     };
+    
+    networking.runResolvconfAtActivation = lib.mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to perform a resolvconf update as part of a profile activation script.
+        You may want to disable this if you use software that manages resolv.conf directly.
+      '';
+    };
 
     networking.proxy = {
 
@@ -198,8 +207,9 @@ in
           ln -s /run/systemd/resolve/resolv.conf /run/resolvconf/interfaces/systemd
         ''}
 
-        # Make sure resolv.conf is up to date if not managed by systemd
-        ${optionalString (!config.services.resolved.enable) ''
+        # Make sure resolv.conf is up to date, if this is needed.
+        # For example, systemd resolved will disable it.
+        ${optionalString config.networking.runResolvconfAtActivation ''
           ${pkgs.openresolv}/bin/resolvconf -u
         ''}
       '';
diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index ecd547322d3c..bb8c66ecb7a1 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -32,6 +32,8 @@ with lib;
 
     users.extraUsers.systemd-resolve.uid = config.ids.uids.systemd-resolve;
     users.extraGroups.systemd-resolve.gid = config.ids.gids.systemd-resolve;
+    
+    networking.runResolvconfAtActivation = false;
 
   };
 
