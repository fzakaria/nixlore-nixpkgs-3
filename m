From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wireguard: use fetchzip instead of fetchurl
Date: Fri, 18 May 2018 22:15:30 +0000
Message-ID: <40744.patch.95cf07fc95d8@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744/commits/95cf07fc95d869c433ad96aaaca5a09f1065c97e
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because cgit snapshots are not deterministic.
---
 pkgs/os-specific/linux/wireguard/default.nix      | 6 +++---
 pkgs/tools/networking/wireguard-tools/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
index c82831782e97..a62fce5cd616 100644
--- a/pkgs/os-specific/linux/wireguard/default.nix
+++ b/pkgs/os-specific/linux/wireguard/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, kernel }:
+{ stdenv, fetchzip, kernel }:
 
 # module requires Linux >= 3.10 https://www.wireguard.io/install/#kernel-requirements
 assert stdenv.lib.versionAtLeast kernel.version "3.10";
@@ -7,9 +7,9 @@ stdenv.mkDerivation rec {
   name = "wireguard-${version}";
   version = "0.0.20180514";
 
-  src = fetchurl {
+  src = fetchzip {
     url    = "https://git.zx2c4.com/WireGuard/snapshot/WireGuard-${version}.tar.xz";
-    sha256 = "1nk6yj1gdmpar99zzw39n1v795m6fxsrilg37d02jm780rgbd5g8";
+    sha256 = "15z0s1i8qyq1fpw8j6rky53ffrpp3f49zn1022jwdslk4g0ncaaj";
   };
 
   preConfigure = ''
diff --git a/pkgs/tools/networking/wireguard-tools/default.nix b/pkgs/tools/networking/wireguard-tools/default.nix
index 8f983082a800..f34119893c48 100644
--- a/pkgs/tools/networking/wireguard-tools/default.nix
+++ b/pkgs/tools/networking/wireguard-tools/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, libmnl, useSystemd ? stdenv.isLinux }:
+{ stdenv, lib, fetchzip, libmnl, useSystemd ? stdenv.isLinux }:
 
 let
   inherit (lib) optional optionalString;
@@ -8,9 +8,9 @@ stdenv.mkDerivation rec {
   name = "wireguard-tools-${version}";
   version = "0.0.20180514";
 
-  src = fetchurl {
+  src = fetchzip {
     url    = "https://git.zx2c4.com/WireGuard/snapshot/WireGuard-${version}.tar.xz";
-    sha256 = "1nk6yj1gdmpar99zzw39n1v795m6fxsrilg37d02jm780rgbd5g8";
+    sha256 = "15z0s1i8qyq1fpw8j6rky53ffrpp3f49zn1022jwdslk4g0ncaaj";
   };
 
   preConfigure = "cd src";
