From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] slock: add patch to fix CVE-2016-6866
Date: Fri, 07 Oct 2016 08:53:13 +0000
Message-ID: <19319.patch.c35a35999283@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/c35a359992836a61116e6f5259fb34e766b944b0
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/slock/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/screensavers/slock/default.nix b/pkgs/misc/screensavers/slock/default.nix
index 4e419b6cbb6d..8c4d5f9abc2a 100644
--- a/pkgs/misc/screensavers/slock/default.nix
+++ b/pkgs/misc/screensavers/slock/default.nix
@@ -1,10 +1,17 @@
-{ stdenv, fetchurl, xproto, libX11, libXext, libXrandr }:
+{ stdenv, fetchurl, fetchpatch, xproto, libX11, libXext, libXrandr }:
 stdenv.mkDerivation rec {
   name = "slock-1.3";
   src = fetchurl {
     url = "http://dl.suckless.org/tools/${name}.tar.gz";
     sha256 = "065xa9hl7zn0lv2f7yjxphqsa35rg6dn9hv10gys0sh4ljpa7d5s";
   };
+  patches = [
+    (fetchpatch {
+      url = "http://s1m0n.dft-labs.eu/files/slock/slock.c.patch";
+      addPrefixes = true;
+      sha256 = "1g79y8yi04lnw9pyydxjh5hrw6cyqg2l0h5nv8qz62w844n4psi6";
+    })
+  ];
   buildInputs = [ xproto libX11 libXext libXrandr ];
   installFlags = "DESTDIR=\${out} PREFIX=";
   meta = with stdenv.lib; {
