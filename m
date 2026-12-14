From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trgui-ng: add wrapGAppsHook
Date: Mon, 14 Dec 2026 22:55:11 +0000
Message-ID: <602538.patch.3d40f56f324b@nixpkgs.nixlore.dev>
In-Reply-To: <602538@nixpkgs.nixlore.dev>
References: <602538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602538/commits/3d40f56f324b0ff3a47891f5db3710acff02ac7f
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes crash when trying to open a torrent file

```
(TrguiNG:151518): GLib-GIO-ERROR **: 23:48:11.208: Settings schema 'org.gtk.Settings.FileChooser' is not installed
[1]    151518 abort (core dumped)  TrguiNG
```
---
 pkgs/by-name/tr/trgui-ng/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/trgui-ng/package.nix b/pkgs/by-name/tr/trgui-ng/package.nix
index b27d00a3614f..4b3039ddb1f8 100644
--- a/pkgs/by-name/tr/trgui-ng/package.nix
+++ b/pkgs/by-name/tr/trgui-ng/package.nix
@@ -13,6 +13,7 @@
   pkg-config,
   rustPlatform,
   webkitgtk_4_1,
+  wrapGAppsHook3,
 }:
 let
   version = "1.5.1";
@@ -80,6 +81,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # coreaudio-sys runs bindgen, which needs libclang
     rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    # provides file picker dialog
+    wrapGAppsHook3
   ];
 
   buildInputs = [
