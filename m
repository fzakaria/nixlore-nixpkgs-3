From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p11-kit: use meson
Date: Wed, 13 Nov 2019 13:21:06 +0000
Message-ID: <73341.patch.c66835b42ae3@nixpkgs.nixlore.dev>
In-Reply-To: <73341@nixpkgs.nixlore.dev>
References: <73341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73341/commits/c66835b42ae345d16a76e651cb916edf6e7f1a69
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/p11-kit/default.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
index f13ae141a816..290897e8edf3 100644
--- a/pkgs/development/libraries/p11-kit/default.nix
+++ b/pkgs/development/libraries/p11-kit/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, pkgconfig, which
-, gettext, libffi, libiconv, libtasn1
+{ stdenv, fetchFromGitHub, fetchpatch, meson, pkgconfig, which
+, gettext, libffi, libiconv, libtasn1, ninja
 }:
 
 stdenv.mkDerivation rec {
@@ -16,17 +16,12 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev"];
   outputBin = "dev";
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig which ];
+  nativeBuildInputs = [ meson pkgconfig which ninja ];
   buildInputs = [ gettext libffi libiconv libtasn1 ];
 
-  autoreconfPhase = ''
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    "--without-trust-paths"
+  mesonFlags = [
+    "-Dsystem_config=${placeholder "out"}/etc"
+    "-Dsystemd=disabled"
   ]; # TODO: store trust anchors in a directory common to Nix and NixOS
 
   enableParallelBuilding = true;
