From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keychron-udev-rules: stop exposing key presses through hidraw
Date: Mon, 28 Dec 2026 23:45:13 +0000
Message-ID: <608730.patch.eb4febdb272f@nixpkgs.nixlore.dev>
In-Reply-To: <608730@nixpkgs.nixlore.dev>
References: <608730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608730/commits/eb4febdb272f303667cbfcf3dbf7378694040c7c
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

(cherry picked from commit ce34cd4237f49f70339fce317623b79b1f890798)

The release note goes into the 26.11 file instead of the 27.05 one.
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  6 ++++++
 pkgs/by-name/ke/keychron-udev-rules/package.nix   | 13 +++++++++++--
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4a449c064c90..b524f7af7c2a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -321,6 +321,12 @@
 - [`services.litellm`](#opt-services.litellm.enable) fails to start without a master key since `litellm` 1.104.0, which refuses to serve unauthenticated requests.
   Set `LITELLM_MASTER_KEY` through [](#opt-services.litellm.environmentFile).
 
+- `hardware.keyboard.qmk.keychronSupport` no longer gives users access to every raw HID interface of Keychron devices, because some of these interfaces carry key presses.
+  Only the configuration interfaces of known devices stay accessible through this option, currently those of the Keychron M5 8K mouse and the Ultra-Link 8K receiver.
+  `hardware.keyboard.qmk.enable` still covers keyboards with a QMK configuration interface.
+  If Keychron Launcher stops working with your device, add a rule for the device's configuration interface through [](#opt-services.udev.packages).
+  Consider contributing the rule to `keychron-udev-rules`.
+
 - Artalk has been updated to 2.10.0. Its default configuration and data
   directory discovery changed; see the [upstream migration
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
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
