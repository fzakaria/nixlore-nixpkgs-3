From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/various: replace `mkEnableOption null // {...` with `mkEnableOption "" // {...`
Date: Fri, 13 Nov 2026 18:49:08 +0000
Message-ID: <587800.patch.8d8710c08587@nixpkgs.nixlore.dev>
In-Reply-To: <587800@nixpkgs.nixlore.dev>
References: <587800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587800/commits/8d8710c08587ecc26062512827974a17ff67494f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/hyprland.nix   |  4 +--
 nixos/modules/security/pam.nix                |  2 +-
 nixos/modules/security/soteria.nix            |  2 +-
 .../services/display-managers/regreet.nix     |  2 +-
 .../services/hardware/bitbox-bridge.nix       |  2 +-
 nixos/modules/services/hardware/lact.nix      |  2 +-
 .../home-automation/matterjs-server.nix       |  2 +-
 nixos/modules/services/web-servers/tusd.nix   |  2 +-
 .../system/boot/loader/limine/limine.nix      | 30 +++++++++----------
 nixos/modules/virtualisation/qemu-vm.nix      |  2 +-
 10 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index d15c6e373881..8a4949936a32 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -52,7 +52,7 @@ in
       default = true;
     };
 
-    withUWSM = lib.mkEnableOption null // {
+    withUWSM = lib.mkEnableOption "" // {
       description = ''
         Launch Hyprland with the UWSM (Universal Wayland Session Manager) session manager.
         This has improved systemd support and is recommended for most users.
@@ -66,7 +66,7 @@ in
       '';
     };
 
-    systemd.setPath.enable = lib.mkEnableOption null // {
+    systemd.setPath.enable = lib.mkEnableOption "" // {
       default = lib.versionOlder cfg.package.version "0.41.2";
       defaultText = lib.literalExpression ''lib.versionOlder cfg.package.version "0.41.2"'';
       example = false;
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index db800be0dcce..161b0672ca39 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -654,7 +654,7 @@ let
             pkgsText = "pkgs.kdePackages";
           };
 
-          forceRun = lib.mkEnableOption null // {
+          forceRun = lib.mkEnableOption "" // {
             description = ''
               The `force_run` option is used to tell the PAM module for KWallet
               to forcefully run even if no graphical session (such as a GUI
diff --git a/nixos/modules/security/soteria.nix b/nixos/modules/security/soteria.nix
index 1e2b59e5714d..e7227cc3da8f 100644
--- a/nixos/modules/security/soteria.nix
+++ b/nixos/modules/security/soteria.nix
@@ -10,7 +10,7 @@ let
 in
 {
   options.security.soteria = {
-    enable = lib.mkEnableOption null // {
+    enable = lib.mkEnableOption "" // {
       description = ''
         Whether to enable Soteria, a Polkit authentication agent
         for any desktop environment.
diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
index 4558003c917a..9b9b462ffee1 100644
--- a/nixos/modules/services/display-managers/regreet.nix
+++ b/nixos/modules/services/display-managers/regreet.nix
@@ -15,7 +15,7 @@ in
   ];
 
   options.services.displayManager.regreet = {
-    enable = lib.mkEnableOption null // {
+    enable = lib.mkEnableOption "" // {
       description = ''
         Enable ReGreet, a clean and customizable greeter for greetd.
 
diff --git a/nixos/modules/services/hardware/bitbox-bridge.nix b/nixos/modules/services/hardware/bitbox-bridge.nix
index 44ca6ca5582b..5742ec38e500 100644
--- a/nixos/modules/services/hardware/bitbox-bridge.nix
+++ b/nixos/modules/services/hardware/bitbox-bridge.nix
@@ -22,7 +22,7 @@ in
         '';
       };
 
-      runOnMount = lib.mkEnableOption null // {
+      runOnMount = lib.mkEnableOption "" // {
         default = true;
         description = ''
           Run bitbox-bridge.service only when hardware wallet is plugged, also registers the systemd device unit.
diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
index e797892b585f..431d2e4d9bab 100644
--- a/nixos/modules/services/hardware/lact.nix
+++ b/nixos/modules/services/hardware/lact.nix
@@ -13,7 +13,7 @@ in
   meta.maintainers = [ lib.maintainers.johnrtitor ];
 
   options.services.lact = {
-    enable = lib.mkEnableOption null // {
+    enable = lib.mkEnableOption "" // {
       description = ''
         Whether to enable LACT, a tool for monitoring, configuring and overclocking GPUs.
 
diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
index b46b0aadf707..920d5dfc0d3f 100644
--- a/nixos/modules/services/home-automation/matterjs-server.nix
+++ b/nixos/modules/services/home-automation/matterjs-server.nix
@@ -25,7 +25,7 @@ in
       description = "TCP port the WebSocket API listens on.";
     };
 
-    openFirewall = lib.mkEnableOption null // {
+    openFirewall = lib.mkEnableOption "" // {
       description = "Whether to open the WebSocket API port in the firewall.";
     };
 
diff --git a/nixos/modules/services/web-servers/tusd.nix b/nixos/modules/services/web-servers/tusd.nix
index 4c81491b1f2f..7abd5d507e55 100644
--- a/nixos/modules/services/web-servers/tusd.nix
+++ b/nixos/modules/services/web-servers/tusd.nix
@@ -61,7 +61,7 @@ in
       description = "The directory to store uploads in.";
     };
 
-    behindProxy = lib.mkEnableOption null // {
+    behindProxy = lib.mkEnableOption "" // {
       description = "Whether to respect X-Forwarded-* and similar headers which may be set by proxies.";
     };
 
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index e658d24569e5..d776c1b99592 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -100,7 +100,7 @@ in
     enable = lib.mkEnableOption "the Limine Bootloader";
     package = lib.mkPackageOption pkgs "limine" { };
 
-    enableNg = lib.mkEnableOption null // {
+    enableNg = lib.mkEnableOption "" // {
       description = ''
         Whether to install Limine with `limine-install-ng`, a Rust rewrite of
         the Python installer that does not need Python at install time.
@@ -110,7 +110,7 @@ in
       '';
     };
 
-    enableEditor = lib.mkEnableOption null // {
+    enableEditor = lib.mkEnableOption "" // {
       description = ''
         Whether to allow editing the boot entries before booting them.
         It is recommended to set this to false, as it allows gaining root
@@ -201,21 +201,21 @@ in
       '';
     };
 
-    validateChecksums = lib.mkEnableOption null // {
+    validateChecksums = lib.mkEnableOption "" // {
       default = true;
       description = ''
         Whether to validate file checksums before booting.
       '';
     };
 
-    panicOnChecksumMismatch = lib.mkEnableOption null // {
+    panicOnChecksumMismatch = lib.mkEnableOption "" // {
       description = ''
         Whether or not checksum validation failure should be a fatal
         error at boot time.
       '';
     };
 
-    efiSupport = lib.mkEnableOption null // {
+    efiSupport = lib.mkEnableOption "" // {
       default = pkgs.stdenv.hostPlatform.isEfi;
       defaultText = lib.literalExpression "pkgs.stdenv.hostPlatform.isEfi";
       description = ''
@@ -223,7 +223,7 @@ in
       '';
     };
 
-    efiInstallAsRemovable = lib.mkEnableOption null // {
+    efiInstallAsRemovable = lib.mkEnableOption "" // {
       default = !efi.canTouchEfiVariables;
       defaultText = lib.literalExpression "!config.boot.loader.efi.canTouchEfiVariables";
       description = ''
@@ -233,7 +233,7 @@ in
       '';
     };
 
-    biosSupport = lib.mkEnableOption null // {
+    biosSupport = lib.mkEnableOption "" // {
       default = !cfg.efiSupport && pkgs.stdenv.hostPlatform.isx86;
       defaultText = lib.literalExpression "!config.boot.loader.limine.efiSupport && pkgs.stdenv.hostPlatform.isx86";
       description = ''
@@ -257,7 +257,7 @@ in
       '';
     };
 
-    enrollConfig = lib.mkEnableOption null // {
+    enrollConfig = lib.mkEnableOption "" // {
       default = cfg.panicOnChecksumMismatch;
       defaultText = lib.literalExpression "boot.loader.limine.panicOnChecksumMismatch";
       description = ''
@@ -266,7 +266,7 @@ in
       '';
     };
 
-    force = lib.mkEnableOption null // {
+    force = lib.mkEnableOption "" // {
       description = ''
         Force installation even if the safety checks fail, use absolutely only if necessary!
       '';
@@ -284,7 +284,7 @@ in
     };
 
     secureBoot = {
-      enable = lib.mkEnableOption null // {
+      enable = lib.mkEnableOption "" // {
         description = ''
           Whether to use sign the limine binary with sbctl.
 
@@ -303,12 +303,12 @@ in
         '';
       };
 
-      autoGenerateKeys = lib.mkEnableOption null // {
+      autoGenerateKeys = lib.mkEnableOption "" // {
         description = "Generate keys automatically when none exists during bootloader installation";
       };
 
       autoEnrollKeys = {
-        enable = lib.mkEnableOption null // {
+        enable = lib.mkEnableOption "" // {
           description = "Enroll automatically generated keys";
         };
         extraArgs = lib.mkOption {
@@ -322,7 +322,7 @@ in
       };
 
       signAdditionalFiles = {
-        enable = lib.mkEnableOption null // {
+        enable = lib.mkEnableOption "" // {
           default = cfg.secureBoot.enable;
           defaultText = lib.literalExpression "boot.loader.limine.secureBoot.enable";
           description = ''
@@ -432,14 +432,14 @@ in
           '';
         };
 
-        helpHidden = lib.mkEnableOption null // {
+        helpHidden = lib.mkEnableOption "" // {
           description = ''
             Whether or not to hide the keybinds at the top of the screen.
           '';
         };
       };
       graphicalTerminal = {
-        enable = lib.mkEnableOption null // {
+        enable = lib.mkEnableOption "" // {
           default = true;
           example = false;
           description = ''
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fcf1b3d19546..bbf15dc1cebd 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -965,7 +965,7 @@ in
       '';
     };
 
-    virtualisation.useBIOSBoot = mkEnableOption null // {
+    virtualisation.useBIOSBoot = mkEnableOption "" // {
       description = ''
         If enabled for legacy MBR VMs, the VM image will have a separate boot
         partition mounted at /boot.
