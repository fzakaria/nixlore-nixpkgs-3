From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] stevia: download source from sources.phosh.mobi
Date: Mon, 14 Dec 2026 21:29:01 +0000
Message-ID: <602501.patch.92cd19fd31c7@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/92cd19fd31c79df86a079f8932b9bc3e94b590a1
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212901.a1IiR_oUHXOkQP6WqXZ-ACxOiyJP19gzmccy0xSDFB4@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/st/stevia/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index e68b765e2543..5c599cfe5a7a 100644
--- a/pkgs/by-name/st/stevia/package.nix
+++ b/pkgs/by-name/st/stevia/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchurl,
   meson,
   ninja,
   pkg-config,
@@ -24,21 +24,16 @@
   libhandy,
   libxkbcommon,
   systemdLibs,
-  nix-update-script,
+  directoryListingUpdater,
   dconf,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "stevia";
   version = "0.59.0";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "World/Phosh";
-    repo = "stevia";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/yaXYxAQvpaoJqoMI2kP0VnonUpogz4D+eQ7jWAa3gQ=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
+  src = fetchurl {
+    url = "https://sources.phosh.mobi/releases/phosh-osk-stevia/phosh-osk-stevia-${finalAttrs.version}.tar.xz";
+    hash = "sha256-l/nUAgG6dY9O9s6mnjb+fJvef7lCukMeLNHWRAxkY48=";
   };
 
   mesonFlags = [
@@ -82,7 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
     dconf
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = directoryListingUpdater {
+      pname = "phosh-osk-stevia";
+    };
+  };
 
   meta = {
     description = "User friendly on screen keyboard for Phosh";
