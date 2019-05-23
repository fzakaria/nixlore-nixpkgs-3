From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/80] Fix up ebtables derivation
Date: Thu, 23 May 2019 20:54:38 +0000
Message-ID: <61972.patch.c135efc96db4@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/c135efc96db47408dfa1f250fbc9a88de2840e20
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ebtables/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/ebtables/default.nix b/pkgs/os-specific/linux/ebtables/default.nix
index 520ef218c3b7..71f6f9017501 100644
--- a/pkgs/os-specific/linux/ebtables/default.nix
+++ b/pkgs/os-specific/linux/ebtables/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, enableStatic ? false }:
 
-stdenv.mkDerivation (rec {
+stdenv.mkDerivation rec {
   name = "ebtables-${version}";
   version = "2.0.10-4";
 
@@ -41,7 +41,6 @@ stdenv.mkDerivation (rec {
       "-Du_int32_t=uint32_t"
     ];
 
-  dontStrip = enableDebug;
   preInstall = "mkdir -p $out/etc/sysconfig";
 
   meta = with stdenv.lib; {
@@ -50,4 +49,4 @@ stdenv.mkDerivation (rec {
     license = licenses.gpl2;
     platforms = platforms.linux;
   };
-};
+}
