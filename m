From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.2.4 -> 0.3.0
Date: Thu, 17 Dec 2026 09:08:54 +0000
Message-ID: <603595.patch.8f8b86779a54@nixpkgs.nixlore.dev>
In-Reply-To: <603595@nixpkgs.nixlore.dev>
References: <603595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603595/commits/8f8b86779a545926a602ad25ae758d8629143fc5
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/y0sif/whisrs/compare/v0.2.4...v0.3.0
Release notes: https://github.com/y0sif/whisrs/releases/tag/v0.3.0

The new local-transcribe feature (on by default) adds the whisrs-engine
worker, which cargo installs beside whisrsd. The upstream udev rule is
now contrib/70-whisrs.rules.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wh/whisrs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index e66976ff44ce..fd4a8cad2786 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -18,7 +18,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.2.4";
+  version = "0.3.0";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/1OjOfwomzo/F9Mt5nEwlI1Hjhoa4bC4va/CqiWpXo4=";
+    hash = "sha256-cWhFF7z78zi7R6RJKygggnzxjyZ+5A/Zu1vNHtMyyM8=";
   };
 
-  cargoHash = "sha256-D1ziNgfHSuf9RJNWvZlA97/yUBOJ9HtVE7kcUc71uTE=";
+  cargoHash = "sha256-mWsu6zCsLOWY0Gp2SExaHEmVQFptZ3N/snkC1XfjOVk=";
 
   nativeBuildInputs = [
     cmake
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   patches = [ ./nixos-uinput-setup.patch ];
 
-  # contrib/99-whisrs.rules is deliberately not installed: it grants /dev/uinput
+  # contrib/70-whisrs.rules is deliberately not installed: it grants /dev/uinput
   # to the `input` group and would override the `uinput` group set by NixOS's
   # hardware.uinput.enable. Users should enable that option instead.
   postInstall = ''
