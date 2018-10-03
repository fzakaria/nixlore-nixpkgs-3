From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird: fix build with rustc that supports aarch64-fuchsia
Date: Wed, 03 Oct 2018 11:19:02 +0000
Message-ID: <47734.patch.935e1629ad22@nixpkgs.nixlore.dev>
In-Reply-To: <47734@nixpkgs.nixlore.dev>
References: <47734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47734/commits/935e1629ad227d98d15fbca870c9f0d45aa28716
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/thunderbird/default.nix     | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
index d925838e642c..ab4a152e6451 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkgconfig, gtk2, pango, perl, python, zip, libIDL
+{ lib, stdenv, fetchurl, fetchpatch, pkgconfig, gtk2, pango, perl, python, zip, libIDL
 , libjpeg, zlib, dbus, dbus-glib, bzip2, xorg
 , freetype, fontconfig, file, nspr, nss, libnotify
 , yasm, libGLU_combined, sqlite, unzip
@@ -31,6 +31,14 @@ in stdenv.mkDerivation rec {
     sha512 = "1933csh6swcx1z35lbxfkxlln36mx2mny28rzxz53r480wcvar8zcj77gwb06hzn6j5cvqls7qd5n6a7x43sp7w9ykkf4kf9gmlccya";
   };
 
+  patches = [
+    # https://bugzilla.mozilla.org/show_bug.cgi?id=1479540
+    (fetchpatch {
+      url = "https://hg.mozilla.org/mozilla-central/raw-diff/36f4ba2fb6f5/build/moz.configure/init.configure";
+      sha256 = "0aml7mnwrcfcqr79wbw2rgxl58i1hxglx7c73ipydnizvydqyq7w";
+    })
+  ];
+
   # from firefox, but without sound libraries
   buildInputs =
     [ gtk2 zip libIDL libjpeg zlib bzip2
