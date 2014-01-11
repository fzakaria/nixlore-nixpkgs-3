From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Add version numbers to name and remove comment
Date: Sat, 11 Jan 2014 16:05:37 +0000
Message-ID: <1496.patch.9c4a58515d0a@nixpkgs.nixlore.dev>
In-Reply-To: <1496@nixpkgs.nixlore.dev>
References: <1496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1496/commits/9c4a58515d0a538776bc4cc0e5e3639f796e4001
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gupnp-av/default.nix | 2 +-
 pkgs/development/libraries/gupnp/default.nix    | 2 +-
 pkgs/development/libraries/libsoup/default.nix  | 2 +-
 pkgs/top-level/all-packages.nix                 | 4 +---
 4 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/gupnp-av/default.nix b/pkgs/development/libraries/gupnp-av/default.nix
index ef78b4d185d3..0f4e783ff6e2 100644
--- a/pkgs/development/libraries/gupnp-av/default.nix
+++ b/pkgs/development/libraries/gupnp-av/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, gupnp, pkgconfig }:
 
 stdenv.mkDerivation {
-  name = "gupnp-av";
+  name = "gupnp-av-0.12.4";
   version = "0.12.4";
   src = fetchurl {
     url = mirror://gnome/sources/gupnp-av/0.12/gupnp-av-0.12.4.tar.xz;
diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
index 4bd4c1aee268..84c2df9b817c 100644
--- a/pkgs/development/libraries/gupnp/default.nix
+++ b/pkgs/development/libraries/gupnp/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, pkgconfig, glib, libxml2, gssdp, libsoup, libuuid }:
  
 stdenv.mkDerivation {
-  name = "gupnp";
+  name = "gupnp-0.20.9";
   version = "0.20.9";
 
   src = fetchurl {
diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
index 5e0cae657f88..c9203ec34c66 100644
--- a/pkgs/development/libraries/libsoup/default.nix
+++ b/pkgs/development/libraries/libsoup/default.nix
@@ -4,7 +4,7 @@
 , intltool, python }:
 
 stdenv.mkDerivation {
-  name = "libsoup";
+  name = "libsoup-2.45";
   version = "2.45";
 
   src = fetchurl {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 145655011fe2..8507fe0eed2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1105,9 +1105,7 @@ let
 
   gupnp_igd = callPackage ../development/libraries/gupnp-igd {};
 
-  gupnptools = callPackage ../tools/networking/gupnp-tools {
-#    inherit (gnome) libsoup libglade gnomeicontheme;
-  };
+  gupnptools = callPackage ../tools/networking/gupnp-tools {};
 
   gvpe = builderDefsPackage ../tools/networking/gvpe {
     inherit openssl gmp nettools iproute;
