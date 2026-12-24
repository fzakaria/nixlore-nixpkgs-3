From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] ejabberd: 26.09 -> 26.12
Date: Thu, 24 Dec 2026 09:41:22 +0000
Message-ID: <606832.patch.cc4375707089@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/cc437570708953e5ebb25293fa006a5075e76f44
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094122.v-KaVo6ugBZ2JxxbVLkCAs2yAmPsT7-fMbooB7-l8dI@z>

Diff: https://github.com/processone/ejabberd/compare/26.09...26.12

Changelog: https://github.com/processone/ejabberd/releases/tag/26.12
(cherry picked from commit a81efac615fed086f7160bcac25a599068e700f6)
---
 pkgs/by-name/ej/ejabberd/package.nix    |  4 +-
 pkgs/by-name/ej/ejabberd/rebar-deps.nix | 68 ++++++++++++++++---------
 2 files changed, 46 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index b64bacf1a615..134f09742862 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -144,7 +144,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ejabberd";
-  version = "26.09";
+  version = "26.12";
 
   nativeBuildInputs = [
     makeWrapper
@@ -184,7 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "processone";
     repo = "ejabberd";
     tag = finalAttrs.version;
-    hash = "sha256-wSrzb+UOqCFp/vk+Q8spukKBzRqquIPt6fkmyVFAz0w=";
+    hash = "sha256-Jc3XlE3Gl2DK8RgLgyJpm6EO/cKj47Exr4jvGbe+I9I=";
   };
 
   passthru.tests = {
diff --git a/pkgs/by-name/ej/ejabberd/rebar-deps.nix b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
index 4e0b37925d4c..883aca141d3e 100644
--- a/pkgs/by-name/ej/ejabberd/rebar-deps.nix
+++ b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
@@ -12,6 +12,16 @@ in
 let
   self = packages // (overrides self packages);
   packages = with self; {
+    quickrand = builder {
+      name = "quickrand";
+      version = "2.0.7";
+      src = fetchHex {
+        pkg = "quickrand";
+        version = "2.0.7";
+        sha256 = "sha256-uKy/iaIkvCF8MHDKi+vG6yNtvn+XZ5k7J0CE6gRNNfA=";
+      };
+      beamDeps = [ ];
+    };
     yconf = builder {
       name = "yconf";
       version = "1.0.23";
@@ -24,11 +34,11 @@ let
     };
     xmpp = builder {
       name = "xmpp";
-      version = "1.13.5";
+      version = "1.14.0";
       src = fetchHex {
         pkg = "xmpp";
-        version = "1.13.5";
-        sha256 = "sha256-qpYyd7qpa3dZ4JUt2TfxC8LUT+EEPKAz3oATFMr6vF0=";
+        version = "1.14.0";
+        sha256 = "sha256-hBjVcUJhzCm6LoFeBtWaRmWB6dwJH5SQ4ng2MSYbnJc=";
       };
       beamDeps = [
         ezlib
@@ -39,13 +49,23 @@ let
         stringprep
       ];
     };
+    uuid = builder {
+      name = "uuid";
+      version = "2.0.7";
+      src = fetchHex {
+        pkg = "uuid_erl";
+        version = "2.0.7";
+        sha256 = "sha256-Tkxco0YdxHxeFX7UKqOYGgU7ehhnkq+XKiexSpSJMk4=";
+      };
+      beamDeps = [ quickrand ];
+    };
     stun = builder {
       name = "stun";
-      version = "1.2.23";
+      version = "1.2.24";
       src = fetchHex {
         pkg = "stun";
-        version = "1.2.23";
-        sha256 = "sha256-2KGp8/ZUvFEwRoQDtmyqXcJJ6oWEiB3FQELrwib84kk=";
+        version = "1.2.24";
+        sha256 = "sha256-ag/9w1X+3x4m/yJN77j3DiCCISrmc6mXmNeydXmPDAU=";
       };
       beamDeps = [
         fast_tls
@@ -124,11 +144,11 @@ let
     };
     p1_acme = builder {
       name = "p1_acme";
-      version = "1.0.31";
+      version = "1.0.32";
       src = fetchHex {
         pkg = "p1_acme";
-        version = "1.0.31";
-        sha256 = "sha256-m1kiqQq5TaWInmTeXMrTrcbmim08P7cI3VA3V7Iy2xw=";
+        version = "1.0.32";
+        sha256 = "sha256-kX5W+CISmIpnpDy8LUYxcm2UwfbQ7qhyauZjuP/z/CY=";
       };
       beamDeps = [
         idna
@@ -158,21 +178,21 @@ let
     };
     jose = builder {
       name = "jose";
-      version = "1.11.12";
+      version = "1.11.13";
       src = fetchHex {
         pkg = "jose";
-        version = "1.11.12";
-        sha256 = "sha256-MekrZT6SELaWdlzdiFQ3RX3hrdKpAR2S+M9j5GQbq3s=";
+        version = "1.11.13";
+        sha256 = "sha256-Fdi9DwGrKdF3Ho2h9g+cmHJbI6F/cxLN1A6OJ1e9mMc=";
       };
       beamDeps = [ ];
     };
     idna = builder {
       name = "idna";
-      version = "7.1.0";
+      version = "8.0.0";
       src = fetchHex {
         pkg = "idna";
-        version = "7.1.0";
-        sha256 = "sha256-aulZoCW/Nt9hqMq4UI2WVIkbVCaoTETYLer/1t34xx8=";
+        version = "8.0.0";
+        sha256 = "sha256-4MXOeEbxRRWvZhQqVbgJfV9G0Q35I154HxaL71YivPk=";
       };
       beamDeps = [ ];
     };
@@ -188,21 +208,21 @@ let
     };
     fast_xml = builder {
       name = "fast_xml";
-      version = "1.1.61";
+      version = "1.1.62";
       src = fetchHex {
         pkg = "fast_xml";
-        version = "1.1.61";
-        sha256 = "sha256-C9GFUP0dJRYFlkJNnAHAM6znSVviWZZ5ELxTNiIrVJk=";
+        version = "1.1.62";
+        sha256 = "sha256-0J9J7Hi+A9kHNrodNlLBZWIcftjgt+KT5HgQCm+o0PU=";
       };
       beamDeps = [ p1_utils ];
     };
     fast_tls = builder {
       name = "fast_tls";
-      version = "1.1.26";
+      version = "1.1.27";
       src = fetchHex {
         pkg = "fast_tls";
-        version = "1.1.26";
-        sha256 = "sha256-aw1N0jCQN1Zeuqms858CgI9fghWjkQGh2jPCpbG1mz8=";
+        version = "1.1.27";
+        sha256 = "sha256-ouRHH2g5zH3HNGEkNXVWou7bx38SOxyAuO8E/1WNtnU=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -218,11 +238,11 @@ let
     };
     esip = builder {
       name = "esip";
-      version = "1.0.61";
+      version = "1.0.62";
       src = fetchHex {
         pkg = "esip";
-        version = "1.0.61";
-        sha256 = "sha256-9SBZWihyCUNDYQGL9DBED6FAMY0o2aC7JVol2NJr87k=";
+        version = "1.0.62";
+        sha256 = "sha256-fTdUDzEUkUhjKO4sGrbMB6pezInoCo7lC2e8E7tOfPA=";
       };
       beamDeps = [
         fast_tls
