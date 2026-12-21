From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] enlightenment.enlightenment: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:43:02 +0000
Message-ID: <605503.patch.dadd0f7303ea@nixpkgs.nixlore.dev>
In-Reply-To: <605503@nixpkgs.nixlore.dev>
References: <605503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605503/commits/dadd0f7303ea08fdee7864195b7cb1b774732ff3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/desktops/enlightenment/enlightenment/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/enlightenment/default.nix b/pkgs/desktops/enlightenment/enlightenment/default.nix
index cef502ea214d..cd54d2ccb6ab 100644
--- a/pkgs/desktops/enlightenment/enlightenment/default.nix
+++ b/pkgs/desktops/enlightenment/enlightenment/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   meson,
   ninja,
   pkg-config,
@@ -34,7 +35,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-tB34dx9g47lqGXOuVm10JcU6gznxjlTjEjAhh4HaL6k=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    efl # eldbus-codegen
     gettext
     meson
     ninja
@@ -42,6 +47,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of enlightenment_remote
     alsa-lib
     acpid # for systems with ACPI for lid events, AC/Battery plug in/out etc
     bc # for the Everything module calculator mode
@@ -73,7 +79,7 @@ stdenv.mkDerivation rec {
   '';
 
   mesonFlags = [
-    "-D systemdunitdir=lib/systemd/user"
+    "-Dsystemdunitdir=lib/systemd/user"
   ]
   ++ lib.optional waylandSupport "-Dwl=true";
 
