From: "Bert Moens" <bert.moens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rhvoice: remove
Date: Fri, 22 Dec 2017 14:45:10 +0000
Message-ID: <32979.patch.1f6feaf2dc4b@nixpkgs.nixlore.dev>
In-Reply-To: <32979@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979/commits/1f6feaf2dc4b8dbcaffe74d572c6ebbdd7a94212
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rhvoice/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/rhvoice/default.nix b/pkgs/applications/audio/rhvoice/default.nix
index 3ec908c0d392..4422972092bb 100644
--- a/pkgs/applications/audio/rhvoice/default.nix
+++ b/pkgs/applications/audio/rhvoice/default.nix
@@ -1,7 +1,6 @@
 { stdenv, lib, pkgconfig, fetchFromGitHub, scons, python, glibmm, libao
 }:
 
-with lib;
 stdenv.mkDerivation rec {
   name = "rhvoice";
   #version = "2017-09-24";
@@ -55,8 +54,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A free and open source speech synthesizer for Russian language and others";
     homepage = https://github.com/Olga-Yakovleva/RHVoice/wiki;
-    license = licenses.lgpl3;
-    maintainers = with maintainers; [ berce ];
-    platforms = with platforms; all;
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ berce ];
+    platforms = with lib.platforms; all;
   };
 }
