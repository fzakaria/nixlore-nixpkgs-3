From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] cups-filters: Fix banners
Date: Sat, 17 Jan 2015 10:39:12 +0000
Message-ID: <5811.patch.c981a89bce64@nixpkgs.nixlore.dev>
In-Reply-To: <5811@nixpkgs.nixlore.dev>
References: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811/commits/c981a89bce644695d6ad65ecd1b5be9dd08973f2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was looking in cups' prefix for the PDF templates. So for instance
printing a CUPS test page wouldn't work.

(cherry picked from commit 0aa452e1797c811adb3038f086908c7c03079a0b)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/misc/cups/filters.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
index 31ef0bc0efcd..6ec1840fb6c6 100644
--- a/pkgs/misc/cups/filters.nix
+++ b/pkgs/misc/cups/filters.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "1bq48nnrarlbf6qc93bz1n5wlh6j420gppbck3r45sinwhz5wa7m";
   };
 
-  buildInputs = [ 
+  buildInputs = [
     pkgconfig cups poppler fontconfig libjpeg libpng perl
     ijs qpdf dbus
   ];
@@ -18,9 +18,19 @@ stdenv.mkDerivation rec {
   preBuild = ''
     substituteInPlace Makefile --replace "/etc/rc.d" "$out/etc/rc.d"
   '';
+
   configureFlags = "--with-pdftops=pdftops --enable-imagefilters";
+
   makeFlags = "CUPS_SERVERBIN=$(out)/lib/cups CUPS_DATADIR=$(out)/share/cups CUPS_SERVERROOT=$(out)/etc/cups";
 
+  # Ensure that bannertopdf can find the PDF templates in $out. (By
+  # default, it assumes that cups and cups-filters are installed in
+  # the same prefix.)
+  postConfigure =
+    ''
+      substituteInPlace config.h --replace ${cups}/share/cups/data $out/share/cups/data
+    '';
+
   meta = {
     homepage = http://www.linuxfoundation.org/collaborate/workgroups/openprinting/cups-filters;
     description = "Backends, filters, and other software that was once part of the core CUPS distribution but is no longer maintained by Apple Inc";
