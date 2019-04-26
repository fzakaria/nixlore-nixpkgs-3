From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckb-next service: apply udev rules provided by package
Date: Fri, 26 Apr 2019 11:58:05 +0000
Message-ID: <60263.patch.0817815c6d71@nixpkgs.nixlore.dev>
In-Reply-To: <60263@nixpkgs.nixlore.dev>
References: <60263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60263/commits/0817815c6d71d43a6ecce7c8c7854fecaaaaeefe
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/ckb-next.nix  | 1 +
 pkgs/tools/misc/ckb-next/default.nix | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/ckb-next.nix b/nixos/modules/hardware/ckb-next.nix
index fe0ca9f26d54..1346d8243aed 100644
--- a/nixos/modules/hardware/ckb-next.nix
+++ b/nixos/modules/hardware/ckb-next.nix
@@ -36,6 +36,7 @@ in
 
     config = mkIf cfg.enable {
       environment.systemPackages = [ cfg.package ];
+      services.udev.packages = [ cfg.package ];
 
       systemd.services.ckb-next = {
         description = "Corsair Keyboards and Mice Daemon";
diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
index 8189a07c214b..c46e59a2004d 100644
--- a/pkgs/tools/misc/ckb-next/default.nix
+++ b/pkgs/tools/misc/ckb-next/default.nix
@@ -1,5 +1,5 @@
 { stdenv, mkDerivation, fetchFromGitHub, substituteAll, udev
-, pkgconfig, qtbase, cmake, zlib, kmod }:
+, pkgconfig, qtbase, cmake, zlib, kmod, gnused }:
 
 mkDerivation rec {
   version = "0.4.2";
@@ -38,6 +38,9 @@ mkDerivation rec {
       inherit kmod;
     })
   ];
+  postPatch = ''
+    sed -i 's:/usr/bin/env sed:${gnused}/bin/sed:g' linux/udev/99-ckb-next-daemon.rules
+  '';
 
   meta = with stdenv.lib; {
     description = "Driver and configuration tool for Corsair keyboards and mice";
