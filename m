From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] cardinal: fix CardinalNative
Date: Sun, 11 Jan 2026 05:18:03 +0000
Message-ID: <478929.patch.083b69662d7c@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/083b69662d7ca9b6ee4cd03b183d3b246f9f3ae9
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardinal/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/cardinal/package.nix b/pkgs/by-name/ca/cardinal/package.nix
index 37f93ea83b28..f530b3ce9930 100644
--- a/pkgs/by-name/ca/cardinal/package.nix
+++ b/pkgs/by-name/ca/cardinal/package.nix
@@ -24,6 +24,9 @@
   python3,
   speexdsp,
   libglvnd,
+  SDL2,
+  alsa-lib,
+  libpulseaudio,
   headless ? false,
 }:
 
@@ -76,6 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
     libsndfile
     speexdsp
     libglvnd
+    SDL2
+    alsa-lib
+    libpulseaudio
   ];
 
   hardeningDisable = [ "format" ];
@@ -87,14 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional headless "HEADLESS=true";
 
   postInstall = ''
-    wrapProgram $out/bin/Cardinal \
-    --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}
-
-    wrapProgram $out/bin/CardinalMini \
-    --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}
-
-    # this doesn't work and is mainly just a test tool for the developers anyway.
-    rm -f $out/bin/CardinalNative
+    for bin in Cardinal CardinalMini CardinalNative; do
+    wrapProgram $out/bin/$bin \
+      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}
+    done
   '';
 
   meta = {
