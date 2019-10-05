From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.blcr: mark as broken
Date: Sat, 05 Oct 2019 17:17:01 +0000
Message-ID: <70480.patch.35e5718b111c@nixpkgs.nixlore.dev>
In-Reply-To: <70480@nixpkgs.nixlore.dev>
References: <70480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70480/commits/35e5718b111c651f823cf7fe562244419bc0e945
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails[1] because the kernel version check only accounts for
2.* and 3.*.

This package has been broken for a while, however, so rather than attempt to
figure out if it can be made to work with 4.* and older, just mark it broken
for now.

For ZHF[2]

[1]: https://hydra.nixos.org/build/102520936
[2]: https://github.com/NixOS/nixpkgs/issues/68361
---
 pkgs/os-specific/linux/blcr/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/blcr/default.nix b/pkgs/os-specific/linux/blcr/default.nix
index e018f4622b48..8ebf66923a38 100644
--- a/pkgs/os-specific/linux/blcr/default.nix
+++ b/pkgs/os-specific/linux/blcr/default.nix
@@ -1,9 +1,5 @@
 { stdenv, fetchurl, kernel, perl, makeWrapper }:
 
-# BLCR version 0.8.6 should works with linux kernel up to version 3.17.x
-
-assert stdenv.lib.versionOlder "3.18" kernel.version;
-
 stdenv.mkDerivation {
   name = "blcr_${kernel.version}-0.8.6pre4";
 
@@ -36,6 +32,7 @@ stdenv.mkDerivation {
     homepage = https://ftg.lbl.gov/projects/CheckpointRestart/;
     license = stdenv.lib.licenses.gpl2;
     platforms = stdenv.lib.platforms.linux;
+    broken = stdenv.lib.versionOlder "3.18" kernel.version;
     maintainers = with stdenv.lib.maintainers; [
       z77z
     ];
