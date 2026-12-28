From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sg-323: 1.2.0 -> 1.3.0
Date: Mon, 28 Dec 2026 22:27:49 +0000
Message-ID: <608692.patch.148fa2ccbb06@nixpkgs.nixlore.dev>
In-Reply-To: <608692@nixpkgs.nixlore.dev>
References: <608692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608692/commits/148fa2ccbb06ef7ebd7bbc8c645e98da1b37f9e6
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sg-323/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index dfb8506bdb0f..e17c85c293c5 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SG-323";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "greyboxaudio";
     repo = "SG-323";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-rh39WakJbDjSJCE/RBAmJrSlJgR6sD5e8SNkbsFCdek=";
+    hash = "sha256-bmsoyZ445KQApNpoMMnf35yxKGBULhbTHYbIVK0lB7E=";
   };
 
   nativeBuildInputs = [
@@ -74,14 +74,14 @@ stdenv.mkDerivation (finalAttrs: {
   # JUCE still believes XInput2 is present (the stub for the missing
   # XIQueryVersion returns 0, which equals Success), so it discards all core
   # pointer events and the GUI stops responding to the mouse entirely.
-  env.NIX_LDFLAGS = toString [
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux (toString [
     "-lX11"
     "-lXcursor"
     "-lXext"
     "-lXi"
     "-lXinerama"
     "-lXrandr"
-  ];
+  ]);
 
   # Fontconfig error: Cannot load default config file: No such file: (null)
   env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
@@ -124,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Ursa Major Stargate 323 reverb plugin";
     homepage = "https://github.com/greyboxaudio/SG-323";
-    changelog = "https://github.com/greyboxaudio/SG-323/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/greyboxaudio/SG-323/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ magnetophon ];
     platforms = lib.platforms.all;
