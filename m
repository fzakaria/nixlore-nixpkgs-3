From: "Felix Rath" <felixm.rath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: fix file dialogs on Linux
Date: Thu, 24 Dec 2026 20:05:37 +0000
Message-ID: <607014.patch.bd7a92790b2d@nixpkgs.nixlore.dev>
In-Reply-To: <607014@nixpkgs.nixlore.dev>
References: <607014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607014/commits/bd7a92790b2dcf64266b00e30d7fd32dfac3155a
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (Claude Opus 5.6)
---
 pkgs/by-name/ha/halloy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 7dc4ed85c0bf..3e998f8f1e3d 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -17,6 +17,7 @@
   alsa-lib,
   zstd,
   aws-lc,
+  dbus,
 
   # Halloy comes with native support for a Tor proxy using Arti
   # https://halloy.chat/configuration/proxy#tor
@@ -67,6 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         wayland
         vulkan-loader
         libxkbcommon
+        dbus # loaded with dlopen by rfd, for the file dialogs
       ];
     in
     ''
