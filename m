From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix up ebtables derivation
Date: Sun, 11 Nov 2018 18:23:17 +0000
Message-ID: <50242.patch.8a8698608cf0@nixpkgs.nixlore.dev>
In-Reply-To: <50242@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242/commits/8a8698608cf037967ef4636189e26247fa0fc631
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
