From: "vitalikr2x3" <vitalikr2x3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lyrics-term: format
Date: Tue, 29 Dec 2026 11:27:02 +0000
Message-ID: <608886.patch.841560c2b647@nixpkgs.nixlore.dev>
In-Reply-To: <608886@nixpkgs.nixlore.dev>
References: <608886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608886/commits/841560c2b647d2142c81981e93bf6da9d534174b
X-GitHub-Login: vitalikr2x3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229112702.G92rgZDgZrZDNKgtIbWErTOYyjn1acLRRRha4quptFE@z>

---
 pkgs/by-name/ly/lyrics-term/package.nix | 34 ++++++++++++++++---------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ly/lyrics-term/package.nix b/pkgs/by-name/ly/lyrics-term/package.nix
index 6858674c9578..446b28ea43c0 100644
--- a/pkgs/by-name/ly/lyrics-term/package.nix
+++ b/pkgs/by-name/ly/lyrics-term/package.nix
@@ -1,13 +1,14 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, curl
-, freetype
-, dbus
-, nlohmann_json
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  curl,
+  freetype,
+  dbus,
+  nlohmann_json,
 }:
 
 let
@@ -36,8 +37,17 @@ stdenv.mkDerivation (finalAttrs: {
     cp subprojects/packagefiles/ckdl/meson.build subprojects/ckdl/meson.build
   '';
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
-  buildInputs = [ curl freetype dbus nlohmann_json ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    curl
+    freetype
+    dbus
+    nlohmann_json
+  ];
 
   mesonFlags = [ "-Dspicy=false" ];
 
