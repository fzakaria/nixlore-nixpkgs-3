From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/30] seadrive-gui: fix not working without seadrive-daemon installed
Date: Mon, 12 Aug 2019 20:14:31 +0000
Message-ID: <66540.patch.0e11668a50c1@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/0e11668a50c1dcea52d82020c662369f420d7de8
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seadrive-gui/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
index 25d1315f6b9b..0eff8af0a52e 100644
--- a/pkgs/applications/networking/seadrive-gui/default.nix
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -1,5 +1,6 @@
 { cmake
 , fetchFromGitHub
+, makeWrapper
 , pkgconfig
 , stdenv
 # Package dependencies
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    makeWrapper
     pkgconfig
   ];
   buildInputs = [
@@ -47,6 +49,10 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
 
+  postInstall = ''
+    makeWrapper ${seadrive-daemon}/bin/seadrive $out/bin/seadrive
+  '';
+
   meta = {
     homepage = https://github.com/haiwen/seadrive-gui;
     description = "GUI part of Seafile drive";
