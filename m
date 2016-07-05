From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: make optional dependencies optional
Date: Tue, 05 Jul 2016 10:35:26 +0000
Message-ID: <16723.patch.69818598144e@nixpkgs.nixlore.dev>
In-Reply-To: <16723@nixpkgs.nixlore.dev>
References: <16723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16723/commits/69818598144e7985999d0a81b529dfa795a163c6
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/21.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/gnupg/21.nix b/pkgs/tools/security/gnupg/21.nix
index 1266e57e76f3..de13f3389937 100644
--- a/pkgs/tools/security/gnupg/21.nix
+++ b/pkgs/tools/security/gnupg/21.nix
@@ -3,9 +3,9 @@
 
 # Each of the dependencies below are optional.
 # Gnupg can be built without them at the cost of reduced functionality.
-, pinentry ? null, x11Support ? true
-, adns ? null, gnutls ? null, libusb ? null, openldap ? null
-, readline ? null, zlib ? null, bzip2 ? null
+, pinentry ? null, adns ? null, gnutls ? null, libusb ? null
+, openldap ? null, readline ? null, zlib ? null, bzip2 ? null
+, x11Support ? true
 }:
 
 with stdenv.lib;
@@ -23,9 +23,14 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    pkgconfig libgcrypt libassuan libksba libiconv npth gettext texinfo
-    readline libusb gnutls adns openldap zlib bzip2
-  ];
+    pkgconfig libgcrypt libassuan libksba libiconv npth gettext texinfo ]
+      ++ optional (adns     != null) adns
+      ++ optional (bzip2    != null) bzip2
+      ++ optional (gnutls   != null) gnutls
+      ++ optional (libusb   != null) libusb
+      ++ optional (openldap != null) openldap
+      ++ optional (readline != null) readline
+      ++ optional (zlib     != null) zlib;
 
   postPatch = stdenv.lib.optionalString stdenv.isLinux ''
     sed -i 's,"libpcsclite\.so[^"]*","${pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
