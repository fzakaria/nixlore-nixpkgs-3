From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/digitalbox: inline udev rules
Date: Fri, 20 Sep 2019 21:22:13 +0000
Message-ID: <69168.patch.234439d1a3d0@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168/commits/234439d1a3d0ab6d2e05f95b60e388b38ca45155
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hardware/udev-rules/digitalbitbox.nix       | 12 ++++--------
 .../modules/programs/digitalbitbox/default.nix  |  5 +----
 .../applications/misc/digitalbitbox/default.nix | 17 +----------------
 3 files changed, 6 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/hardware/udev-rules/digitalbitbox.nix b/nixos/modules/hardware/udev-rules/digitalbitbox.nix
index 0888cfbef2a8..418dd3d7c4fd 100644
--- a/nixos/modules/hardware/udev-rules/digitalbitbox.nix
+++ b/nixos/modules/hardware/udev-rules/digitalbitbox.nix
@@ -15,16 +15,12 @@ in
         Enables udev rules for Digital Bitbox devices.
       '';
     };
-
-    package = mkOption {
-      type = types.package;
-      default = pkgs.digitalbitbox;
-      defaultText = "pkgs.digitalbitbox";
-      description = "The Digital Bitbox package to use. This can be used to install a package with udev rules that differ from the defaults.";
-    };
   };
 
   config = mkIf cfg.enable {
-    services.udev.packages = [ cfg.package ];
+    services.udev.extraRules = ''
+      SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
+      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
+    '';
   };
 }
diff --git a/nixos/modules/programs/digitalbitbox/default.nix b/nixos/modules/programs/digitalbitbox/default.nix
index 2fe0a14412c5..3bb2ec82b38e 100644
--- a/nixos/modules/programs/digitalbitbox/default.nix
+++ b/nixos/modules/programs/digitalbitbox/default.nix
@@ -26,10 +26,7 @@ in
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
-    hardware.digitalbitbox = {
-      enable = true;
-      package = cfg.package;
-    };
+    hardware.digitalbitbox.enable = true;
   };
 
   meta = {
diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
index a4f6b1ce9881..ad4a9870141b 100644
--- a/pkgs/applications/misc/digitalbitbox/default.nix
+++ b/pkgs/applications/misc/digitalbitbox/default.nix
@@ -14,12 +14,6 @@
 , qttools
 , qtwebsockets
 , qtmultimedia
-, udevRule51 ? ''
-,   SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
-, ''
-, udevRule52 ? ''
-,   KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
-, ''
 , writeText
 }:
 
@@ -43,10 +37,7 @@
 #     system.udev.packages = [ pkgs.digitalbitbox ];
 
 # See https://digitalbitbox.com/start_linux for more information.
-let
-  copyUdevRuleToOutput = name: rule:
-    "cp ${writeText name rule} $out/etc/udev/rules.d/${name}";
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "digitalbitbox";
   version = "2.2.2";
 
@@ -69,7 +60,6 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     libevent
     libtool
-    udev
     libusb
     qrencode
 
@@ -105,11 +95,6 @@ in stdenv.mkDerivation rec {
 
     wrapProgram "$out/bin/dbb-cli" --prefix LD_LIBRARY_PATH : "$out/lib"
     wrapProgram "$out/bin/dbb-app" --prefix LD_LIBRARY_PATH : "$out/lib"
-
-    # Provide udev rules as documented in https://digitalbitbox.com/start_linux
-    mkdir -p "$out/etc/udev/rules.d"
-    ${copyUdevRuleToOutput "51-hid-digitalbox.rules" udevRule51}
-    ${copyUdevRuleToOutput "52-hid-digitalbox.rules" udevRule52}
   '';
 
   enableParallelBuilding = true;
