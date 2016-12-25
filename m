From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/88] lvm2: Add an option to enable thin provisioning
Date: Sun, 25 Dec 2016 06:10:12 +0000
Message-ID: <21403.patch.3e79944c9fbc@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/3e79944c9fbc8fe22e6132aa677de4f16d64351b
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to be used for libblockdev. I'm a bit hesitant to enable
this by default though, to make sure we don't unnecessarily increase the
closure size of lvm2 (especially if it comes to the initrd, this could
be quite dangerous).

Tested against the tests.installer.lvm NixOS VM test even though it
shouldn't affect the result.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/os-specific/linux/lvm2/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 9dcf9373ed23..bc0c780f67a9 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, pkgconfig, systemd, libudev, utillinux, coreutils, libuuid
 , enable_dmeventd ? false
+, enableThinProvisioning ? false, thin-provisioning-tools ? null
 }:
 
 stdenv.mkDerivation rec {
@@ -29,7 +30,10 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libudev libuuid ];
+
+  buildInputs = [
+    libudev libuuid
+  ] ++ stdenv.lib.optional enableThinProvisioning thin-provisioning-tools;
 
   preConfigure = ''
     substituteInPlace scripts/lvm2_activation_generator_systemd_red_hat.c \
