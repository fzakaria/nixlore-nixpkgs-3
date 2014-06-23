From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dnsmasq: Increase configurability
Date: Mon, 23 Jun 2014 04:11:23 +0000
Message-ID: <3058.patch.40827f67e4c9@nixpkgs.nixlore.dev>
In-Reply-To: <3058@nixpkgs.nixlore.dev>
References: <3058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3058/commits/40827f67e4c929d80e0e674012a9ed7343b8a574
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dnsmasq/default.nix | 39 ++++++++++++++++++++---
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
index 269516c340d5..3fce229c0474 100644
--- a/pkgs/tools/networking/dnsmasq/default.nix
+++ b/pkgs/tools/networking/dnsmasq/default.nix
@@ -1,5 +1,20 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, pkgconfig
+, withConntrack ? false, libnetfilter_conntrack ? null, libnfnetlink ? null
+, withDbus ? false, dbus ? null
+, withDnssec ? true, nettle ? null
+}:
 
+assert withDnssec -> true;
+assert withConntrack -> libnetfilter_conntrack != null && libnfnetlink != null;
+assert withDbus -> dbus != null;
+
+with stdenv.lib;
+let
+  copts = [ ]
+    ++ optional withDnssec "DNSSEC"
+    ++ optional withConntrack "CONNTRACK"
+    ++ optional withDbus "DBUS";
+in
 stdenv.mkDerivation rec {
   name = "dnsmasq-2.71";
 
@@ -8,13 +23,27 @@ stdenv.mkDerivation rec {
     sha256 = "1i1l2s2bcs6yx05wh1p2rf4bl0jfdgmg77b33gh44r1rdbv6933x";
   };
 
-  makeFlags = "DESTDIR= BINDIR=$(out)/bin MANDIR=$(out)/man LOCALEDIR=$(out)/share/locale";
+  buildInputs = [ pkgconfig ]
+    ++ optionals withConntrack [ libnetfilter_conntrack libnfnetlink ]
+    ++ optional withDbus dbus
+    ++ optional withDnssec nettle;
+
+  buildPhase = ''
+    make COPTS="${concatStringsSep " " (map (n: "-DHAVE_${n}") copts)}"
+  '';
+
+  installFlags = [
+    "DESTDIR= "
+    "BINDIR=$(out)/bin"
+    "MANDIR=$(out)/man"
+    "LOCALEDIR=$(out)/share/locale"
+  ];
 
   meta = {
     description = "An integrated DNS, DHCP and TFTP server for small networks";
     homepage = http://www.thekelleys.org.uk/dnsmasq/doc.html;
-    license = "GPL";
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.eelco ];
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ eelco ];
   };
 }
