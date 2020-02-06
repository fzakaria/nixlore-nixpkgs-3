From: =?utf-8?q?Hernawan_Fa=C3=AFz_Abdillah?= <3030950+Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepcb: Fix platform plugin xcb not found
Date: Thu, 06 Feb 2020 01:59:00 +0000
Message-ID: <79301.patch.2d4ee4017680@nixpkgs.nixlore.dev>
In-Reply-To: <79301@nixpkgs.nixlore.dev>
References: <79301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79301/commits/2d4ee4017680db7052596d65e5d4bca0079430e7
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/librepcb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
index da10ca34b879..09003f77088b 100644
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ b/pkgs/applications/science/electronics/librepcb/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, qtbase, qttools, qmake, wrapQtAppsHook }:
+{ lib, mkDerivation, fetchFromGitHub, qtbase, qttools, qmake, wrapQtAppsHook }:
 
-stdenv.mkDerivation {
+mkDerivation {
   pname = "librepcb";
   version = "0.1.2";
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     wrapQtApp $out/bin/librepcb
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "A free EDA software to develop printed circuit boards";
     homepage = https://librepcb.org/;
     maintainers = with maintainers; [ luz ];
