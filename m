From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchShebangs instead of patchfile + /usr/bin/env
Date: Sun, 15 Jun 2014 05:50:38 +0000
Message-ID: <2944.patch.72fd350d3184@nixpkgs.nixlore.dev>
In-Reply-To: <2944@nixpkgs.nixlore.dev>
References: <2944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2944/commits/72fd350d3184182c0e49194bf52e1ed1bf9efcd8
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hopefully fixes the build on Hydra.
---
 pkgs/tools/X11/nitrogen/default.nix             |  2 +-
 pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch | 10 ----------
 2 files changed, 1 insertion(+), 11 deletions(-)
 delete mode 100644 pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch

diff --git a/pkgs/tools/X11/nitrogen/default.nix b/pkgs/tools/X11/nitrogen/default.nix
index beecffd4b06f..182c058e1c12 100644
--- a/pkgs/tools/X11/nitrogen/default.nix
+++ b/pkgs/tools/X11/nitrogen/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = "-lX11";
 
-  patches = [ ./nitrogen-env-bash.patch ];
+  patchPhase = "patchShebangs data/icon-theme-installer";
 
   meta = {
     description = "A wallpaper browser and setter for X11";
diff --git a/pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch b/pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch
deleted file mode 100644
index dd8574dcd628..000000000000
--- a/pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/data/icon-theme-installer b/data/icon-theme-installer
-index 328cf73..ca5d226 100755
---- a/data/icon-theme-installer
-+++ b/data/icon-theme-installer
-@@ -1,4 +1,4 @@
--#!/bin/bash
-+#!/usr/bin/env bash
- 
- # icon-theme-installer
- # Copyright (C) 2006 Novell, Inc.
