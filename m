From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-remote-desktop: add autoAddDriverRunpath for NVENC/CUDA
Date: Sat, 26 Dec 2026 08:54:11 +0000
Message-ID: <607553.patch.1dfffdf15a69@nixpkgs.nixlore.dev>
In-Reply-To: <607553@nixpkgs.nixlore.dev>
References: <607553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607553/commits/1dfffdf15a69fd00f223610b15f5683f52e7c6e9
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Oh My Pi (Claude Opus 5.6)
---
 pkgs/by-name/gn/gnome-remote-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-remote-desktop/package.nix b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
index 43ba76e5f9aa..1f5e5c10d03c 100644
--- a/pkgs/by-name/gn/gnome-remote-desktop/package.nix
+++ b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   python3,
   asciidoc,
+  autoAddDriverRunpath,
   wrapGAppsHook3,
   glib,
   libei,
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3
     asciidoc
+    autoAddDriverRunpath
     shaderc # for glslc
     wrapGAppsHook3
   ];
