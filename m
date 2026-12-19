From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: remove libgcrypt usage
Date: Sat, 19 Dec 2026 15:25:19 +0000
Message-ID: <604704.patch.12532beb75d2@nixpkgs.nixlore.dev>
In-Reply-To: <604704@nixpkgs.nixlore.dev>
References: <604704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604704/commits/12532beb75d248685f0278712d70ce9b52d3c903
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webex/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 52cb802ffb3c..49317f58a24f 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -18,7 +18,6 @@
   gtk3,
   harfbuzz,
   libdrm,
-  libgcrypt,
   libglvnd,
   libkrb5,
   libpulseaudio,
@@ -92,7 +91,6 @@ stdenv.mkDerivation rec {
     zlib
     zstd
     libdrm
-    libgcrypt
     libglvnd
     libkrb5
     libpulseaudio
@@ -136,6 +134,10 @@ stdenv.mkDerivation rec {
   dontPatchELF = true;
 
   buildPhase = ''
+    patchelf \
+      --remove-needed libgcrypt.so.20 \
+      opt/Webex/lib/libtp.so
+
     patchelf \
       --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath "${libPath}" \
