From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud{33,34,35}Packages.apps.hmr_enabler: 0-unstable-2024-08-24 -> 1.5.0-dev.0-unstable-2026-08-26
Date: Tue, 22 Dec 2026 16:50:19 +0000
Message-ID: <606029.patch.7956904fe1bb@nixpkgs.nixlore.dev>
In-Reply-To: <606029@nixpkgs.nixlore.dev>
References: <606029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606029/commits/7956904fe1bbcf8dbbea288e5139a5b4b2a1be13
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
index 35f2991515f0..05f65f85f59c 100644
--- a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
+++ b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
@@ -7,18 +7,18 @@
 php.buildComposerProject2 (finalAttrs: {
   pname = "hmr_enabler";
   # composer doesn't support our unstable version format
-  # version = "0-unstable-2024-08-24";
+  # version = "1.5.0-dev.0-unstable-2026-08-26";
   version = "0";
 
   src = fetchFromGitHub {
     owner = "nextcloud";
     repo = "hmr_enabler";
-    rev = "d5d9d330d405ac4aa0de1a87d1133784560462ed";
-    hash = "sha256-uLCpwvMVQ20z9vlO5q/GVPnaaQZ7ZjE8+V/zuqaB9Yo=";
+    rev = "fe035a3c57936adb4b14d6c20ac3b42bfae303a8";
+    hash = "sha256-J43/ZWO++3oQt7o4CIgvUGtsi1823Ml7ZmwloWQifNA=";
   };
 
   composerNoDev = false;
-  vendorHash = "sha256-js9O89jIRxX2DKI+LYjL3d9RsLdzUB4iUNUgngTryz8=";
+  vendorHash = "sha256-Mr8YtYx/+hYVfjfVWPgdB4ymfDlGyRG6b8iJiSAeoI4=";
 
   postInstall = ''
     chmod -R u+w $out/share
