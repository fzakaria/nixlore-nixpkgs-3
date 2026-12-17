From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.2.4 -> 0.3.2
Date: Thu, 17 Dec 2026 09:08:54 +0000
Message-ID: <603595.patch.b7fd05f2a786@nixpkgs.nixlore.dev>
In-Reply-To: <603595@nixpkgs.nixlore.dev>
References: <603595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603595/commits/b7fd05f2a7865284413c7b207e3fe9c384ec7661
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/y0sif/whisrs/compare/v0.2.4...v0.3.2
Release notes:
- https://github.com/y0sif/whisrs/releases/tag/v0.3.0
- https://github.com/y0sif/whisrs/releases/tag/v0.3.1
- https://github.com/y0sif/whisrs/releases/tag/v0.3.2

The new local-transcribe feature (on by default) adds the whisrs-engine
worker, which cargo installs beside whisrsd. The upstream udev rule is
now contrib/70-whisrs.rules.

Drop nixos-uinput-setup.patch: whisrs setup now shows the NixOS
hardware.uinput.enable guidance itself (y0sif/whisrs#326).

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../wh/whisrs/nixos-uinput-setup.patch        | 19 -------------------
 pkgs/by-name/wh/whisrs/package.nix            | 10 ++++------
 2 files changed, 4 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/wh/whisrs/nixos-uinput-setup.patch

diff --git a/pkgs/by-name/wh/whisrs/nixos-uinput-setup.patch b/pkgs/by-name/wh/whisrs/nixos-uinput-setup.patch
deleted file mode 100644
index 5ea7788892f5..000000000000
--- a/pkgs/by-name/wh/whisrs/nixos-uinput-setup.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/src/cli/tui/screens/setup.rs b/src/cli/tui/screens/setup.rs
-index a432cd1..3c2be77 100644
---- a/src/cli/tui/screens/setup.rs
-+++ b/src/cli/tui/screens/setup.rs
-@@ -1678,6 +1678,14 @@ impl Setup {
-                 text: "the rule is in: log out and back in for the input group".into(),
-                 fix: None,
-             },
-+            Uinput::Denied | Uinput::Other(_) if std::path::Path::new("/etc/NIXOS").exists() => CheckRow {
-+                label: "uinput",
-+                mark: Mark::ToDo,
-+                text: "Enable hardware.uinput.enable and add your user to the uinput group \
-+                       in your NixOS configuration. Rebuild, then log out and back in."
-+                    .into(),
-+                fix: None,
-+            },
-             Uinput::Denied => CheckRow {
-                 label: "uinput",
-                 mark: Mark::ToDo,
diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index e66976ff44ce..2ba585e0bdc9 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -18,7 +18,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.2.4";
+  version = "0.3.2";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/1OjOfwomzo/F9Mt5nEwlI1Hjhoa4bC4va/CqiWpXo4=";
+    hash = "sha256-rVfsJpxx2KXPBwebjHbEMC2QsI6sw9iN55TjzcQAzPM=";
   };
 
-  cargoHash = "sha256-D1ziNgfHSuf9RJNWvZlA97/yUBOJ9HtVE7kcUc71uTE=";
+  cargoHash = "sha256-zAQTak3RdzKONDd486pORj2SdbfdyX6Buhxfb9LIzkQ=";
 
   nativeBuildInputs = [
     cmake
@@ -45,9 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
   ];
 
-  patches = [ ./nixos-uinput-setup.patch ];
-
-  # contrib/99-whisrs.rules is deliberately not installed: it grants /dev/uinput
+  # contrib/70-whisrs.rules is deliberately not installed: it grants /dev/uinput
   # to the `input` group and would override the `uinput` group set by NixOS's
   # hardware.uinput.enable. Users should enable that option instead.
   postInstall = ''
