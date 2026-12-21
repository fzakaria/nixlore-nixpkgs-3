From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] switchaudio-osx: modernize
Date: Mon, 21 Dec 2026 07:47:51 +0000
Message-ID: <605373.patch.0e5cc37bc864@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/0e5cc37bc864145d19a80741e8fe71e5512c17c9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sw/switchaudio-osx/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/switchaudio-osx/package.nix b/pkgs/by-name/sw/switchaudio-osx/package.nix
index bc19ec897783..6a1f570c516b 100644
--- a/pkgs/by-name/sw/switchaudio-osx/package.nix
+++ b/pkgs/by-name/sw/switchaudio-osx/package.nix
@@ -5,14 +5,17 @@
   xcbuildHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "switchaudio-osx";
   version = "1.2.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "deweller";
     repo = "switchaudio-osx";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-AZJn5kHK/al94ONfIHcG+W0jyMfgdJkIngN+PVj+I44=";
   };
 
@@ -36,9 +39,10 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Command-line utility to manage audio input/output devices on macOS";
     homepage = "https://github.com/deweller/switchaudio-osx";
+    changelog = "https://github.com/deweller/switchaudio-osx/releases/tag/${finalAttrs.version}";
     mainProgram = "SwitchAudioSource";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ taranarmo ];
     platforms = lib.platforms.darwin;
   };
-}
+})
