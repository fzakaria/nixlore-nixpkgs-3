From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] stevia: use fetchurl to download source & fix systemd user dir
Date: Mon, 14 Dec 2026 21:29:01 +0000
Message-ID: <602501.patch.de3917222908@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/de39172229082ac37209cda764a0f1d6d16ec1cc
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212901.fxacLHOf0sTLQ9V70PykOkCm6cKvSqkW3Tk_mIzpovk@z>

NixOS puts systemd user units in ./share by default.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/st/stevia/package.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index e68b765e2543..3a6e57bf83b7 100644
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
@@ -24,27 +24,22 @@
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
     "-Dgovarnam=disabled" # Isn't packaged as of now
     "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
-    "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
+    "-Dsystemd_user_unit_dir=${placeholder "out"}/share/systemd/user"
   ];
 
   postPatch = ''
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
