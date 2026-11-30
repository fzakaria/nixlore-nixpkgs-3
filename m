From: "faetalize" <oss@faetalize.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] waytator: 1.6.0 -> 1.8.0
Date: Mon, 30 Nov 2026 20:24:05 +0000
Message-ID: <595779.patch.ce8acd58c2a0@nixpkgs.nixlore.dev>
In-Reply-To: <595779@nixpkgs.nixlore.dev>
References: <595779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595779/commits/ce8acd58c2a0f2bdc977de05457eb3faec0d3368
X-GitHub-Login: faetalize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytator/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index af7e649bf3a9..feef3f09509f 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -14,6 +14,7 @@
   libadwaita,
   wayland-protocols,
   ffmpeg,
+  libva,
   libdrm,
   pipewire,
   rubberband,
@@ -28,7 +29,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "waytator";
-  version = "1.6.0";
+  version = "1.8.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "faetalize";
     repo = "waytator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u4YP5zX1pMw5Efa6b/pmcLhXNB5UbCj1gNyCDialTTU=";
+    hash = "sha256-uXvag328FxI7aL04ToDJ6JivF8gEeNCmfK49TPD2Omk=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4-layer-shell
     wayland-protocols
     ffmpeg
+    libva
     libdrm
     pipewire
     rubberband
@@ -80,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/faetalize/waytator";
-    description = "Screenshot annotator and lightweight image and video editor";
+    description = "Fast screen capture and editing";
     license = lib.licenses.gpl3Plus;
     mainProgram = "waytator";
     maintainers = with lib.maintainers; [
