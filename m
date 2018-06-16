From: "Emily Ann Ediger" <dje4321@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brightnessctl: init at 0.3.2
Date: Sat, 16 Jun 2018 14:42:32 +0000
Message-ID: <42102.patch.ae189de42d97@nixpkgs.nixlore.dev>
In-Reply-To: <42102@nixpkgs.nixlore.dev>
References: <42102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42102/commits/ae189de42d97bcdcde5e89caceb72da10968d4f8
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/brightnessctl.nix | 30 +++++++++++++++++++++++
 nixos/modules/module-list.nix            |  1 +
 pkgs/misc/brightnessctl/default.nix      | 31 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 4 files changed, 64 insertions(+)
 create mode 100644 nixos/modules/hardware/brightnessctl.nix
 create mode 100644 pkgs/misc/brightnessctl/default.nix

diff --git a/nixos/modules/hardware/brightnessctl.nix b/nixos/modules/hardware/brightnessctl.nix
new file mode 100644
index 000000000000..341e4b791c23
--- /dev/null
+++ b/nixos/modules/hardware/brightnessctl.nix
@@ -0,0 +1,30 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.hardware.brightnessctl;
+in
+{
+
+  options = {
+
+    hardware.brightnessctl = {
+
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Enable brightnessctl in userspace.
+          This will allow brightness control from users in the video group.
+        '';
+
+      };
+    };
+  };
+
+
+  config = mkIf cfg.enable {
+    services.udev.packages = with pkgs; [ brightnessctl ];
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e45909eb2d6a..cd594b934b83 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -29,6 +29,7 @@
   ./config/vpnc.nix
   ./config/zram.nix
   ./hardware/all-firmware.nix
+  ./hardware/brightnessctl.nix
   ./hardware/ckb.nix
   ./hardware/cpu/amd-microcode.nix
   ./hardware/cpu/intel-microcode.nix
diff --git a/pkgs/misc/brightnessctl/default.nix b/pkgs/misc/brightnessctl/default.nix
new file mode 100644
index 000000000000..22d279296024
--- /dev/null
+++ b/pkgs/misc/brightnessctl/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, coreutils }:
+
+stdenv.mkDerivation rec {
+  name = "brightnessctl-${version}";
+  version = "0.3.2";
+
+  src = fetchurl {
+    url = "https://github.com/Hummer12007/brightnessctl/archive/0.3.2.tar.gz";
+    sha256 = "92687d8739b8395cf942287bdb8905a78b428102ab6029680829ab917363e0ab";
+  };
+
+  patchPhase = ''
+    substituteInPlace 90-brightnessctl.rules --replace /bin/ ${coreutils}/bin/
+    substituteInPlace 90-brightnessctl.rules --replace %k '*'
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/man/man1,etc/udev/rules.d}
+    install -D brightnessctl $out/bin
+    install -D brightnessctl.1 $out/share/man/man1
+    install -D 90-brightnessctl.rules $out/etc/udev/rules.d
+  '';
+
+  meta = {
+    homepage = "https://github.com/Hummer12007/brightnessctl";
+    license = stdenv.lib.licenses.mit;
+    description = "This program allows you read and control device brightness";
+    platforms = stdenv.lib.platforms.linux;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8df186f59872..49d5378c65ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20732,6 +20732,8 @@ with pkgs;
 
   brgenml1cupswrapper = callPackage ../misc/cups/drivers/brgenml1cupswrapper {};
 
+  brightnessctl = callPackage ../misc/brightnessctl { };
+
   calaos_installer = libsForQt5.callPackage ../misc/calaos/installer {};
 
   click = callPackage ../applications/networking/cluster/click { };
