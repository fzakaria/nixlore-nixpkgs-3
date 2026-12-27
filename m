From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hyprlock: 0.9.7 -> 0.9.8
Date: Sun, 27 Dec 2026 19:36:40 +0000
Message-ID: <608186.patch.8ee25fae6ca9@nixpkgs.nixlore.dev>
In-Reply-To: <608186@nixpkgs.nixlore.dev>
References: <608186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608186/commits/8ee25fae6ca931d3e3559a283874691ac2e4ec09
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/hy/hyprlock/package.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index ea28cbb525e5..afacde5d6297 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -2,7 +2,6 @@
   lib,
   gcc16Stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   libxkbcommon,
@@ -22,28 +21,15 @@
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprlock";
-  version = "0.9.7";
+  version = "0.9.8";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprlock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P8pBEk0fKsYlWfYe/Qrt1ovGa5fPSFlqRPn2D3nMV6w=";
+    hash = "sha256-WThhHVl6eX0SmxjV92xJUT1MiBNipxImnSfWAyiVKy4=";
   };
 
-  patches = [
-    # Fix compatibility with hyprgraphics 0.8.0.
-    (fetchpatch {
-      name = "hyprgraphics-0.8.0-compatibility.patch";
-      url = "https://github.com/hyprwm/hyprlock/commit/5a8cc099d6aa.patch";
-      hash = "sha256-b8fm8sy6BbsDVKN4Wj+0koVS3et2J4e/UqMw8XKoPR8=";
-      includes = [
-        "src/defines.hpp"
-        "src/renderer/AsyncResourceManager.hpp"
-      ];
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
