From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] easyrpg-player: fall back to easyrpg-rtp
Date: Wed, 23 Dec 2026 18:34:08 +0000
Message-ID: <606572.patch.626b3f14ca19@nixpkgs.nixlore.dev>
In-Reply-To: <606572@nixpkgs.nixlore.dev>
References: <606572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606572/commits/626b3f14ca19770be05125a2824dae86fbdcdd21
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyrpg-player/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index a712c7665f56..267ffd9f0efe 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -6,6 +6,7 @@
   alsa-lib,
   asciidoctor,
   cmake,
+  easyrpg-rtp,
   fluidsynth,
   fmt,
   freetype,
@@ -52,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "FluidR3_GM.sf2" "FluidR3_GM2-2.sf2"
     substituteInPlace src/decoder_wildmidi.cpp \
       --replace-fail "/etc/wildmidi/wildmidi.cfg" "${wildmidi}/etc/wildmidi/wildmidi.cfg"
+    substituteInPlace src/filefinder_rtp.cpp \
+      --replace-fail "// Add all found paths from the environment" \
+        'env_paths.push_back("${easyrpg-rtp}/share/rtp/" + version_str);'
   '';
 
   nativeBuildInputs = [
@@ -106,6 +110,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "RPG Maker 2000/2003 and EasyRPG games interpreter";
+    longDescription = ''
+      EasyRPG Player runs games made with RPG Maker 2000 and 2003.
+
+      Many of these games need the RPG Maker Runtime Package (RTP). The free
+      replacement from `easyrpg-rtp` is used by default, but it does not cover
+      every file. The original RTP is unfree and has to be obtained separately.
+      To use it, place the folders that contain `CharSet`, `ChipSet`, etc. at:
+
+      - `~/.local/share/rtp/2000`
+      - `~/.local/share/rtp/2003`
+
+      Alternatively, set `RPG2K_RTP_PATH` and `RPG2K3_RTP_PATH` to their
+      locations, or pass `--rtp-path <path>`.
+
+      Files from the original RTP take precedence, and `easyrpg-rtp` fills in
+      any that are missing. Use `--no-rtp` to disable both.
+    '';
     homepage = "https://easyrpg.org/";
     changelog = "https://github.com/EasyRPG/Player/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
