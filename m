From: "Daniel Barlow" <dan@telent.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] copy xen.efi to system $out if EFI
Date: Fri, 08 Jan 2016 09:04:01 +0000
Message-ID: <12230.patch.0b90f7e08cff@nixpkgs.nixlore.dev>
In-Reply-To: <12230@nixpkgs.nixlore.dev>
References: <12230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12230/commits/0b90f7e08cffe81e091503428e3a255265381989
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/xen-dom0.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index b466a221abdb..de41e8d9f4d5 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -97,15 +97,16 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = let efi = !(config.boot.loader.grub.enable && (config.boot.loader.grub.efiSupport == false)); in
+    mkIf cfg.enable {
+
     assertions = [ {
       assertion = pkgs.stdenv.isx86_64;
       message = "Xen currently not supported on ${pkgs.stdenv.system}";
     } {
-      assertion = true; # config.boot.loader.grub.enable && (config.boot.loader.grub.efiSupport == false);
+      assertion = true || !efi;
       message = "Xen currently does not support EFI boot";
     } ];
-
     virtualisation.xen.stored = mkDefault "${pkgs.xen}/bin/oxenstored";
 
     environment.systemPackages = [ pkgs.xen ];
@@ -142,11 +143,10 @@ in
       optionals cfg.trace [ "loglvl=all" "guest_loglvl=all" ] ++
       optional (cfg.domain0MemorySize != 0) "dom0_mem=${toString cfg.domain0MemorySize}M";
 
-    system.extraSystemBuilderCmds =
-      ''
-        ln -s ${pkgs.xen}/boot/xen.gz $out/xen.gz
-        echo "${toString cfg.bootParams}" > $out/xen-params
-      '';
+    system.extraSystemBuilderCmds = toString
+      ([ "ln -s ${pkgs.xen}/boot/xen.gz $out/xen.gz; " ] ++
+        optional (efi) [ "ln -s ${pkgs.xen}/boot/efi/nixos/${pkgs.xen.name}.efi $out/xen.efi; " ] ++
+       [ ''echo "${toString cfg.bootParams}" > $out/xen-params'' ] );
 
     # Mount the /proc/xen pseudo-filesystem.
     system.activationScripts.xen =
