From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] keychron-udev-rules: stop exposing key presses through hidraw
Date: Sat, 26 Dec 2026 14:40:00 +0000
Message-ID: <607658.patch.0b8e29997a5d@nixpkgs.nixlore.dev>
In-Reply-To: <607658@nixpkgs.nixlore.dev>
References: <607658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607658/commits/0b8e29997a5d5fd3fffedf7a787a2bc2d7cd44d6
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rule gave the user of the active session access to every raw HID
interface of every Keychron device connected over USB. On keyboards,
this includes the interfaces that carry key presses, so any process of
that user could record what is typed.

The rule was added so that Keychron Launcher can configure the M5 mouse.
Limit it to the configuration interfaces of the 8K version of that mouse
and of the wireless receiver it uses. QMK keyboards do not need the
rule, because qmk-udev-rules already opens their configuration
interface.
---
 nixos/doc/manual/release-notes/rl-2705.section.md |  6 ++++++
 pkgs/by-name/ke/keychron-udev-rules/package.nix   | 13 +++++++++++--
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..860a2a61c245 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -64,6 +64,12 @@
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
 
+- `hardware.keyboard.qmk.keychronSupport` no longer gives users access to every raw HID interface of Keychron devices, because some of these interfaces carry key presses.
+  Only the configuration interfaces of known devices stay accessible through this option, currently those of the Keychron M5 8K mouse and the Ultra-Link 8K receiver.
+  `hardware.keyboard.qmk.enable` still covers keyboards with a QMK configuration interface.
+  If Keychron Launcher stops working with your device, add a rule for the device's configuration interface through [](#opt-services.udev.packages).
+  Contribute the rule to `keychron-udev-rules` so that it works for others too.
+
 - `programs.clash-verge` has been removed because the `clash-verge-rev` package was unmaintained and thus dropped from nixpkgs.
 
 - The `services.supybot` module has been replaced by the
diff --git a/pkgs/by-name/ke/keychron-udev-rules/package.nix b/pkgs/by-name/ke/keychron-udev-rules/package.nix
index f1bb1ec46e08..d22d47f00f47 100644
--- a/pkgs/by-name/ke/keychron-udev-rules/package.nix
+++ b/pkgs/by-name/ke/keychron-udev-rules/package.nix
@@ -6,14 +6,23 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "keychron-udev-rules";
-  version = "0-unstable-2026-01-07";
+  version = "0-unstable-2026-12-26";
 
   nativeBuildInputs = [ udevCheckHook ];
 
   src = writeTextFile {
     name = "69-keychron.rules";
     text = ''
-      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3434", MODE="0660", TAG+="uaccess"
+      # Configuration interfaces that qmk-udev-rules does not recognize.
+      # When adding a device, match only that interface, because others can carry key presses.
+
+      # Interface 4:
+      # - d028: Ultra-Link 8K, wireless receiver shared by mice and keyboards
+      # - d048: M5 8K, mouse connected by cable
+      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ENV{ID_VENDOR_ID}=="3434", ENV{ID_MODEL_ID}=="d028|d048", ENV{ID_USB_INTERFACE_NUM}=="04", TAG+="uaccess"
+
+      # Stop Linux from treating Keychron keyboards as joysticks.
+      # Remove once systemd includes https://github.com/systemd/systemd/pull/45637
       KERNEL=="event*", SUBSYSTEM=="input", ENV{ID_VENDOR_ID}=="3434", ENV{ID_INPUT_JOYSTICK}=="*?", ENV{ID_INPUT_JOYSTICK}=""
     '';
   };
