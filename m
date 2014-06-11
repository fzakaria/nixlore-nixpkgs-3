From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libtoxcore: audio video support
Date: Wed, 11 Jun 2014 16:13:46 +0000
Message-ID: <2903.patch.eeb816771046@nixpkgs.nixlore.dev>
In-Reply-To: <2903@nixpkgs.nixlore.dev>
References: <2903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2903/commits/eeb816771046cf7ab961ae4c9223eac092fcfcb8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libtoxcore/default.nix            | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libtoxcore/default.nix b/pkgs/development/libraries/libtoxcore/default.nix
index 74597140b8d3..49bb8aa6f547 100644
--- a/pkgs/development/libraries/libtoxcore/default.nix
+++ b/pkgs/development/libraries/libtoxcore/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, fetchurl, autoconf, automake, libtool, libsodium }:
+{ stdenv, fetchurl, autoconf, automake, libtool, libsodium, check
+, pkgconfig, libopus, libvpx
+, avSupport ? true }:
+
+assert avSupport -> pkgconfig != null && libopus != null && libvpx != null;
 
 let
   version = "63f25f86d";
@@ -13,9 +17,18 @@ stdenv.mkDerivation rec {
     sha256 = "194fddqpv40w4yk0sqh5wlpgrm06jmxvgk5530ziahjpf1m5gcw6";
   };
 
+  buildInputs = [
+    autoconf automake libtool libsodium 
+  ] ++ stdenv.lib.optional avSupport [ pkgconfig libopus libvpx ]
+    ++ stdenv.lib.optional doCheck [ check ];
+
   preConfigure = "./autogen.sh";
 
-  buildInputs = [ autoconf automake libtool libsodium ];
+  # Explicitly link against libgcc_s, to work around the infamous
+  # "libgcc_s.so.1 must be installed for pthread_cancel to work".
+  LDFLAGS = stdenv.lib.optionalString doCheck "-lgcc_s";
+  doCheck = false;
+  # important tests pass, others inevitably fail due to the build environment
 
   meta = {
     description = "P2P FOSS instant messaging library aimed to replace Skype with crypto";
