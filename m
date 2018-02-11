From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Review feedback: remove spurious 'mkdir's and fix default argument
Date: Sun, 11 Feb 2018 08:58:35 +0000
Message-ID: <34831.patch.598831986508@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831/commits/598831986508d5e713769e5c2f5e24b10379082b
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 33ff0b0bbd65..e1f0a97eda2d 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, go, procps, removeReferencesTo, fetchFromGitHub }:
 
 let
-  common = { stname, target, installPhase, patches ? null}:
+  common = { stname, target, installPhase, patches ? [] }:
     stdenv.mkDerivation rec {
       version = "0.14.44";
       name = "${stname}-${version}";
@@ -46,7 +46,6 @@ in {
     target = "syncthing";
 
     installPhase = ''
-      mkdir -p $out/bin
       install -Dm755 syncthing $out/bin/syncthing
 
       # This installs man pages in the correct directory according to the suffix
@@ -82,7 +81,6 @@ in {
     target = "stcli";
 
     installPhase = ''
-      mkdir -p $out/bin
       install -Dm755 stcli $out/bin/stcli
     '';
   };
@@ -92,7 +90,6 @@ in {
     target = "stdiscosrv";
 
     installPhase = ''
-      mkdir -p $out/bin
       install -Dm755 stdiscosrv $out/bin/stdiscosrv
     '';
   };
@@ -102,7 +99,6 @@ in {
     target = "strelaysrv";
 
     installPhase = ''
-      mkdir -p $out/bin
       install -Dm755 strelaysrv $out/bin/strelaysrv
     '' + lib.optionalString (stdenv.isLinux) ''
       mkdir -p $out/lib/systemd/system
