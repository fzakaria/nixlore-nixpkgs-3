From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] seadrive-gui: fix qt error
Date: Mon, 12 Aug 2019 20:14:50 +0000
Message-ID: <66540.patch.ee79eab9e08b@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/ee79eab9e08bec1292b7625b98488e6e2bdebbca
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by using qt5 `mkDerivation`.
---
 pkgs/applications/networking/seadrive-gui/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
index 522fc7477995..038250d43722 100644
--- a/pkgs/applications/networking/seadrive-gui/default.nix
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -1,6 +1,6 @@
 { cmake
 , fetchFromGitHub
-, makeWrapper
+, mkDerivation
 , pkgconfig
 , stdenv
 # Package dependencies
@@ -14,7 +14,7 @@
 , seadrive-daemon
 }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "seadrive-gui";
   version = "1.0.7";
 
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    makeWrapper
     pkgconfig
   ];
   buildInputs = [
@@ -45,9 +44,9 @@ stdenv.mkDerivation rec {
   # seadrive-gui calls seadrive-daemon/bin/seadrive at runtime
   # seadrive-daemon implements the actual file syncing,
   # while seadrive-gui is a gui to call and monitor seadrive-daemon
-  postInstall = ''
-    wrapProgram $out/bin/seadrive-gui --prefix PATH : ${stdenv.lib.makeBinPath [ seadrive-daemon ]}
-  '';
+  qtWrapperArgs = [
+    "--prefix PATH : ${stdenv.lib.makeBinPath [ seadrive-daemon ]}"
+  ];
 
   meta = with stdenv.lib; {
     homepage = https://github.com/haiwen/seadrive-gui;
