From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] betaflight-app: include upstream udev rules
Date: Wed, 09 Dec 2026 04:56:02 +0000
Message-ID: <599691.patch.0cc47a6605e8@nixpkgs.nixlore.dev>
In-Reply-To: <599691@nixpkgs.nixlore.dev>
References: <599691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599691/commits/0cc47a6605e8d9022a92954d413f791108d74f5a
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/betaflight-app/72-betaflight.rules        | 16 ++++++++++++++++
 pkgs/by-name/be/betaflight-app/package.nix       |  9 +++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/be/betaflight-app/72-betaflight.rules

diff --git a/pkgs/by-name/be/betaflight-app/72-betaflight.rules b/pkgs/by-name/be/betaflight-app/72-betaflight.rules
new file mode 100644
index 000000000000..74caebfc3976
--- /dev/null
+++ b/pkgs/by-name/be/betaflight-app/72-betaflight.rules
@@ -0,0 +1,16 @@
+# Rules from https://betaflight.com/docs/wiki/guides/current/USB-Flashing#fedora (fetched on 2026-12-08)
+# USB bootloaders (DFU for STM32, GD32, AT32, APM32, X32 and UM32; BOOTSEL for RP2350)
+# STM32
+SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", TAG+="uaccess"
+# GD32
+SUBSYSTEM=="usb", ATTRS{idVendor}=="28e9", ATTRS{idProduct}=="0189", TAG+="uaccess"
+# AT32
+SUBSYSTEM=="usb", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="df11", TAG+="uaccess"
+# APM32
+SUBSYSTEM=="usb", ATTRS{idVendor}=="314b", ATTRS{idProduct}=="0106", TAG+="uaccess"
+# X32
+SUBSYSTEM=="usb", ATTRS{idVendor}=="3997", ATTRS{idProduct}=="df11", TAG+="uaccess"
+# UM32
+SUBSYSTEM=="usb", ATTRS{idVendor}=="396a", ATTRS{idProduct}=="df00", TAG+="uaccess"
+# RP2350 BOOTSEL (Raspberry Pi Pico)
+SUBSYSTEM=="usb", ATTRS{idVendor}=="2e8a", ATTRS{idProduct}=="000f", TAG+="uaccess"
diff --git a/pkgs/by-name/be/betaflight-app/package.nix b/pkgs/by-name/be/betaflight-app/package.nix
index 4ba13779f40c..93d14e4fefa8 100644
--- a/pkgs/by-name/be/betaflight-app/package.nix
+++ b/pkgs/by-name/be/betaflight-app/package.nix
@@ -12,6 +12,7 @@
   glib-networking,
   udev,
   nix-update-script,
+  udevCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -67,6 +68,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook postCheck
   '';
 
+  # include udev rules that allow usb flashing to flight controllers. usable as:
+  # services.udev.packages = [ pkgs.betaflight-app ];
+  nativeInstallCheckInputs = [ udevCheckHook ];
+  doInstallCheck = true;
+  postInstall = ''
+    install -Dm444 ${./72-betaflight.rules} $out/lib/udev/rules.d/72-betaflight.rules
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
