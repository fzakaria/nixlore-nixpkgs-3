From: "Nathan Zadoks" <nathan@nathan7.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot: don't use makeWrapper
Date: Mon, 04 Jan 2016 14:40:29 +0000
Message-ID: <12136.patch.2ed449bbf98b@nixpkgs.nixlore.dev>
In-Reply-To: <12136@nixpkgs.nixlore.dev>
References: <12136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12136/commits/2ed449bbf98b59322eb0fff2b0c7170177648714
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes boot work as shebang.
makeWrapper was kind of unnecessary here anyway,
because boot already *is* a shell script.
---
 pkgs/development/tools/build-managers/boot/builder.sh  | 7 ++++---
 pkgs/development/tools/build-managers/boot/default.nix | 4 +---
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/build-managers/boot/builder.sh b/pkgs/development/tools/build-managers/boot/builder.sh
index a60733089204..d71d7575a861 100644
--- a/pkgs/development/tools/build-managers/boot/builder.sh
+++ b/pkgs/development/tools/build-managers/boot/builder.sh
@@ -8,6 +8,7 @@ chmod -v 755 $boot_bin
 
 patchShebangs $boot_bin
 
-wrapProgram $boot_bin \
-            --set JAVA_HOME "${jdk}" \
-            --prefix PATH ":" "${jdk}/bin"
+sed -i \
+  -e "2iexport JAVA_HOME=${jdk}" \
+  -e "2iexport PATH=${jdk}/bin\${PATH:+:}\$PATH" \
+  $boot_bin
diff --git a/pkgs/development/tools/build-managers/boot/default.nix b/pkgs/development/tools/build-managers/boot/default.nix
index cd5cf5d070ae..b4c4d6e35921 100644
--- a/pkgs/development/tools/build-managers/boot/default.nix
+++ b/pkgs/development/tools/build-managers/boot/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, jdk }:
+{ stdenv, fetchurl, jdk }:
 
 stdenv.mkDerivation rec {
   version = "2.4.2";
@@ -13,8 +13,6 @@ stdenv.mkDerivation rec {
   
   builder = ./builder.sh;
 
-  buildInputs = [ makeWrapper ];
-
   propagatedBuildInputs = [ jdk ];
 
   meta = {
