From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add ipv6calc: calculate/manipulate (not only) IPv6 addresses
Date: Sat, 10 Jan 2015 13:47:56 +0000
Message-ID: <5687.patch.0761330f6469@nixpkgs.nixlore.dev>
In-Reply-To: <5687@nixpkgs.nixlore.dev>
References: <5687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5687/commits/0761330f6469ee7c20d1f7cf6263ecec169dd6ba
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ipv6calc/default.nix | 49 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/tools/networking/ipv6calc/default.nix

diff --git a/pkgs/tools/networking/ipv6calc/default.nix b/pkgs/tools/networking/ipv6calc/default.nix
new file mode 100644
index 000000000000..39f7b3052e0e
--- /dev/null
+++ b/pkgs/tools/networking/ipv6calc/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchurl, geoip, getopt, openssl, perl }:
+
+stdenv.mkDerivation rec {
+  version = "0.97.4";
+  name = "ipv6calc-${version}";
+
+  src = fetchurl {
+    url = "ftp://ftp.bieringer.de/pub/linux/IPv6/ipv6calc/${name}.tar.gz";
+    sha256 = "0ffzqflvm6pfzgjsr3mzq7pwvshhl3h92rg4waza7zyvby4rwb7d";
+  };
+
+  buildInputs = [ geoip getopt openssl perl ];
+
+  patchPhase = ''
+    for i in {,databases/}lib/Makefile.in; do
+      substituteInPlace $i --replace /sbin/ldconfig true
+    done
+    for i in {{,databases/}lib,man}/Makefile.in; do
+      substituteInPlace $i --replace DESTDIR out
+    done
+  '';
+
+  configureFlags = ''
+    --disable-bundled-getopt
+    --disable-bundled-md5
+    --disable-dynamic-load
+    --enable-shared
+    --enable-geoip
+    --with-geoip-db=${geoip}/share/GeoIP
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Calculate/manipulate (not only) IPv6 addresses";
+    longDescription = ''
+      ipv6calc is a small utility to manipulate (not only) IPv6 addresses and
+      is able to do other tricky things. Intentions were convering a given
+      IPv6 address into compressed format, convering a given IPv6 address into
+      the same format like shown in /proc/net/if_inet6 and (because it was not
+      difficult) migrating the Perl program ip6_int into.
+      Now only one utiltity is needed to do a lot.
+    '';
+    homepage = http://www.deepspace6.net/projects/ipv6calc.html;
+    license = with licenses; gpl2;
+    platforms = with platforms; linux;
+    maintainers = with maintainers; [ nckx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 908d64be5de7..7fd13dec684b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1549,6 +1549,8 @@ let
 
   ipmiutil = callPackage ../tools/system/ipmiutil {};
 
+  ipv6calc = callPackage ../tools/networking/ipv6calc {};
+
   ipxe = callPackage ../tools/misc/ipxe { };
 
   ised = callPackage ../tools/misc/ised {};
