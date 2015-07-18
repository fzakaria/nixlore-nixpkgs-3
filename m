From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:36 +0000
Message-ID: <8881.patch.cac43a06bcde@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/cac43a06bcdee9cd3696fc82728451d2649e988e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/debootstrap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/debootstrap/default.nix b/pkgs/tools/misc/debootstrap/default.nix
index 9b6c35f41a47..ff1bff898724 100644
--- a/pkgs/tools/misc/debootstrap/default.nix
+++ b/pkgs/tools/misc/debootstrap/default.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
     cp -r . $d
 
     cat >> $out/bin/debootstrap << EOF
-    #!/bin/sh
+    #! ${stdenv.shell}
     export DEBOOTSTRAP_DIR="''${DEBOOTSTRAP_DIR:-$d}"
     # mount and other tools must be found in chroot. So add default debain paths!
     # TODO only add paths which are required by the scripts!
@@ -102,7 +102,7 @@ stdenv.mkDerivation {
     inherit makedev;
   };
 
-  meta = { 
+  meta = {
     description = "Tool to create a Debian system in a chroot";
     homepage = http://packages.debian.org/de/lenny/debootstrap; # http://code.erisian.com.au/Wiki/debootstrap
     license = stdenv.lib.licenses.gpl2; # gentoo says so.. ?
