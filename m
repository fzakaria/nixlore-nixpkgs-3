From: "David Johnson" <djohnson.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Updated packetdrill
Date: Thu, 09 Mar 2017 22:58:50 +0000
Message-ID: <23679.patch.fd3a47f91e07@nixpkgs.nixlore.dev>
In-Reply-To: <23679@nixpkgs.nixlore.dev>
References: <23679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23679/commits/fd3a47f91e079fc99f38682039294a9df8f95cc6
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 pkgs/tools/networking/packetdrill/default.nix | 16 ++++++++--------
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 9b682da3e343..dd257a495023 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -133,6 +133,7 @@
   dgonyeo = "Derek Gonyeo <derek@gonyeo.com>";
   dipinhora = "Dipin Hora <dipinhora+github@gmail.com>";
   dmalikov = "Dmitry Malikov <malikov.d.y@gmail.com>";
+  dmjio = "David Johnson <djohnson.m@gmail.com>";
   dochang = "Desmond O. Chang <dochang@gmail.com>";
   domenkozar = "Domen Kozar <domen@dev.si>";
   doublec = "Chris Double <chris.double@double.co.nz>";
diff --git a/pkgs/tools/networking/packetdrill/default.nix b/pkgs/tools/networking/packetdrill/default.nix
index 80e59d064445..f7690e447461 100644
--- a/pkgs/tools/networking/packetdrill/default.nix
+++ b/pkgs/tools/networking/packetdrill/default.nix
@@ -1,8 +1,8 @@
-{ pkgs ? import <nixpkgs> {} }:
-pkgs.stdenv.mkDerivation {
+{ stdenv, fetchFromGitHub, bison, flex }:
+stdenv.mkDerivation rec {
   version = "1.0";
   name = "packetdrill-${version}";
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "google";
     repo = "packetdrill";
     rev = "58a7865c47e3a71e92ca0e4cc478c320e1c35f82";
@@ -12,14 +12,14 @@ pkgs.stdenv.mkDerivation {
     export sourceRoot=$(realpath */gtests/net/packetdrill)
   '';
   hardeningDisable = [ "all" ];
-  buildInputs = with pkgs; [ bison flex ];
+  buildInputs = [ bison flex ];
   patches = [ ./nix.patch ];
   enableParallelBuilding = true;
-
   meta = {
-    description = "The packetdrill scripting tool enables quick, precise tests for entire TCP/UDP/IPv4/IPv6 network stacks, from the system call layer down to the NIC hardware";
+    description = "Quick, precise tests for entire TCP/UDP/IPv4/IPv6 network stacks";
     homepage = https://github.com/google/packetdrill;
-    license = "GPLv2";
-    platforms = stdenv.lib.platforms.gnu;
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = with stdenv.lib.maintainers; [ dmjio cleverca22 ];
   };
 }
