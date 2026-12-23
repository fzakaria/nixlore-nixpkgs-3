From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] easyrpg-player: add default MIDI instruments
Date: Wed, 23 Dec 2026 18:34:05 +0000
Message-ID: <606572.patch.d617415eeaf9@nixpkgs.nixlore.dev>
In-Reply-To: <606572@nixpkgs.nixlore.dev>
References: <606572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606572/commits/d617415eeaf9c309a26e83dacce086b29bd502be
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyrpg-player/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index 0f52dec90e26..c86aab23ff44 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -27,6 +27,7 @@
   pixman,
   pkg-config,
   sdl3,
+  soundfont-fluid,
   speexdsp,
   versionCheckHook,
   wildmidi,
@@ -49,6 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    substituteInPlace src/decoder_fluidsynth.cpp \
+      --replace-fail "/usr/share/soundfonts" "${soundfont-fluid}/share/soundfonts" \
+      --replace-fail "FluidR3_GM.sf2" "FluidR3_GM2-2.sf2"
+    substituteInPlace src/decoder_wildmidi.cpp \
+      --replace-fail "/etc/wildmidi/wildmidi.cfg" "${wildmidi}/etc/wildmidi/wildmidi.cfg"
+  '';
+
   nativeBuildInputs = [
     asciidoctor
     cmake
