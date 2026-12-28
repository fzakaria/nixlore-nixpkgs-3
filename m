From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xdg-utils: use bashNonInteractive
Date: Mon, 28 Dec 2026 23:21:57 +0000
Message-ID: <608719.patch.234861087960@nixpkgs.nixlore.dev>
In-Reply-To: <608719@nixpkgs.nixlore.dev>
References: <608719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608719/commits/234861087960f2c9cecf0d278524c35ef9ed0837
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-utils/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index 588af09ea703..441ce6d38382 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -15,7 +15,7 @@
   xmlto,
   # runtime deps
   resholve,
-  bash,
+  bashNonInteractive,
   coreutils,
   dbus,
   file,
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # explicitly provide a runtime shell so patchShebangs is consistent across build platforms
-  buildInputs = [ bash ];
+  buildInputs = [ bashNonInteractive ];
 
   strictDeps = true;
 
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     solutions = [
       {
         scripts = [ "bin/xdg-desktop-icon" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bashNonInteractive}";
         inputs = commonDeps ++ [ xdg-user-dirs ];
         execer = [
           "cannot:${xdg-user-dirs}/bin/xdg-user-dir"
@@ -155,7 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       {
         scripts = [ "bin/xdg-desktop-menu" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bashNonInteractive}";
         inputs = commonDeps ++ [ gawk ];
         fake.external = commonFakes;
         keep."$KDE_SESSION_VERSION" = true;
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       {
         scripts = [ "bin/xdg-email" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bashNonInteractive}";
         inputs = commonDeps ++ [
           gawk
           glib.bin
@@ -196,7 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       {
         scripts = [ "bin/xdg-icon-resource" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bashNonInteractive}";
         inputs = commonDeps;
         fake.external = commonFakes;
         keep."$KDE_SESSION_VERSION" = true;
@@ -205,7 +205,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       {
         scripts = [ "bin/xdg-mime" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bashNonInteractive}";
         inputs = commonDeps ++ [
           file
           gawk
@@ -244,7 +244,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       {
         scripts = [ "bin/xdg-open" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bashNonInteractive}";
         inputs = commonDeps ++ [
           hostname
           glib.bin
@@ -284,7 +284,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       {
         scripts = [ "bin/xdg-screensaver" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bashNonInteractive}";
         inputs = commonDeps ++ [
           hostname
           perl
@@ -324,7 +324,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       {
         scripts = [ "bin/xdg-settings" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bashNonInteractive}";
         inputs = commonDeps ++ [
           jq
           "${placeholder "out"}/bin"
@@ -354,9 +354,9 @@ stdenv.mkDerivation (finalAttrs: {
 
       {
         scripts = [ "bin/xdg-terminal" ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = "${lib.getExe bashNonInteractive}";
         inputs = commonDeps ++ [
-          bash
+          bashNonInteractive
           glib.bin
           which
         ];
