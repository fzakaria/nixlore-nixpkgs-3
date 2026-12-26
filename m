From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] pcsclite: drop sysconfdir meson option
Date: Sat, 26 Dec 2026 13:39:39 +0000
Message-ID: <607638.patch.f2521c80caf2@nixpkgs.nixlore.dev>
In-Reply-To: <607638@nixpkgs.nixlore.dev>
References: <607638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607638/commits/f2521c80caf21e573b940bfd8384704d01e28db6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226133939.UiWhu8Vi6MXAoxEGKjOFRLtQ9vwG-RzzrYHb-m2Y87A@z>

This doesn't seem to change behaviour.
---
 pkgs/by-name/pc/pcsclite/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
index ef25e41e42d8..cc3ba1da9439 100644
--- a/pkgs/by-name/pc/pcsclite/package.nix
+++ b/pkgs/by-name/pc/pcsclite/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   mesonFlags = [
-    (lib.mesonOption "sysconfdir" "/etc")
     # The OS should care on preparing the drivers into this location
     (lib.mesonOption "usbdropdir" "/var/lib/pcsc/drivers")
     (lib.mesonBool "libsystemd" systemdSupport)
