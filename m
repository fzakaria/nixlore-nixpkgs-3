From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp: add pciutils and smartmontools dependencies
Date: Mon, 09 Nov 2015 13:26:18 +0000
Message-ID: <10920.patch.5a3cf21cdd55@nixpkgs.nixlore.dev>
In-Reply-To: <10920@nixpkgs.nixlore.dev>
References: <10920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10920/commits/5a3cf21cdd558047e37515a1a497f74aa00c9f95
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `tlp stat`, `tlp` complained about missing tools. This
patch should fix that.
---
 pkgs/tools/misc/tlp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index 4f90b432d047..7eaed01db71f 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, makeWrapper, perl, systemd, iw, rfkill, hdparm, ethtool, inetutils, kmod
-, enableRDW ? true, networkmanager }:
+, enableRDW ? true, networkmanager, pciutils, smartmontools }:
 
 let version = "0.8";
 in stdenv.mkDerivation {
@@ -28,7 +28,7 @@ in stdenv.mkDerivation {
 
   paths = with stdenv.lib;
           concatMapStringsSep ":" (x: "${x}/bin")
-          ([ iw rfkill hdparm ethtool inetutils systemd kmod ]
+          ([ iw rfkill hdparm ethtool inetutils systemd kmod pciutils smartmontools ]
            ++ optional enableRDW networkmanager
           );
 
