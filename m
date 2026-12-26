From: "van-nessing" <v4n@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-maker: add wayland support
Date: Sat, 26 Dec 2026 01:57:08 +0000
Message-ID: <607470.patch.7ff23f6e51c2@nixpkgs.nixlore.dev>
In-Reply-To: <607470@nixpkgs.nixlore.dev>
References: <607470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607470/commits/7ff23f6e51c2aa11e6e5c6a338929faafd165e17
X-GitHub-Login: van-nessing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

material-maker supports native wayland, however it isn't packaged with
the required libraries.
---
 pkgs/by-name/ma/material-maker/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 80fad5152a59..669c6cd4c767 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -5,12 +5,14 @@
   godot_4_7,
   vulkan-headers,
   vulkan-loader,
+  wayland,
   libx11,
   libxcursor,
   libxext,
   libxfixes,
   libxi,
   libxinerama,
+  libxkbcommon,
   libxrandr,
   libxrender,
   nix-update-script,
@@ -35,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
     vulkan-loader
 
+    wayland
+
+    libxkbcommon
     libxinerama
     libxcursor
     libxext
