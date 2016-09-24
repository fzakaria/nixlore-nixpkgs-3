From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: split out dnsutils & host binaries
Date: Sat, 24 Sep 2016 00:01:57 +0000
Message-ID: <18903.patch.8a80fe3f51d4@nixpkgs.nixlore.dev>
In-Reply-To: <18903@nixpkgs.nixlore.dev>
References: <18903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18903/commits/8a80fe3f51d405633b37e769bef18bf73971e1d3
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tools are commonly used but don't require the other bind binaries.
Bind's libs are used, so they've also been split into an extra output.

The old version of host isn't maintained anymore and was removed From Debian
back in 2009: https://packages.qa.debian.org/h/host.html
---
 pkgs/servers/dns/bind/default.nix      | 11 ++++++++++-
 pkgs/tools/networking/host/default.nix | 26 --------------------------
 pkgs/top-level/all-packages.nix        |  3 ++-
 3 files changed, 12 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/tools/networking/host/default.nix

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index 309b033bca25..e55b3eeb18b9 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "1vxs29w4hnl7jcd7sknga58xv1qk2rcpsxyich7cpp7xi77faxd0";
   };
 
-  outputs = [ "bin" "dev" "out" "man" ];
+  outputs = [ "bin" "lib" "dev" "out" "man" "dnsutils" "host" ];
 
   patches = [ ./dont-keep-configure-flags.patch ./remove-mkdir-var.patch ] ++
     stdenv.lib.optional stdenv.isDarwin ./darwin-openssl-linking-fix.patch;
@@ -40,6 +40,15 @@ stdenv.mkDerivation rec {
     moveToOutput bin/bind9-config $dev
     moveToOutput bin/isc-config.sh $dev
 
+    moveToOutput bin/host $host
+    ln -sf $host/bin/host $bin/bin
+
+    moveToOutput bin/dig $dnsutils
+    moveToOutput bin/nslookup $dnsutils
+    moveToOutput bin/nsupdate $dnsutils
+    ln -sf $dnsutils/bin/{dig,nslookup,nsupdate} $bin/bin
+    ln -sf $host/bin/host $dnsutils/bin
+
     for f in "$out/lib/"*.la; do
       sed -i $f -e 's|-L${openssl.dev}|-L${openssl.out}|g'
     done
diff --git a/pkgs/tools/networking/host/default.nix b/pkgs/tools/networking/host/default.nix
deleted file mode 100644
index 85f94ccba105..000000000000
--- a/pkgs/tools/networking/host/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ fetchurl, stdenv }:
-
-let version = "20000331"; in
-
-stdenv.mkDerivation {
-  name = "host-${version}";
-
-  src = fetchurl {
-    url = "mirror://debian/pool/main/h/host/host_${version}.orig.tar.gz";
-    sha256 = "1g352k80arhwyidsa95nk28xjvzyypmwv3kga2451m3g7fmdqki1";
-  };
-
-  preConfigure = ''
-    makeFlagsArray=(DESTBIN=$out/bin DESTMAN=$out/share/man OWNER=$(id -u) GROUP=$(id -g))
-    mkdir -p "$out/bin"
-    mkdir -p "$out/share/man/man1"
-  '';
-
-  installTargets = "install man";
-
-  meta = {
-    description = "DNS resolution utility";
-    license = "BSD-style";
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7897ab66d2a8..1ec683e1c0ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2081,7 +2081,7 @@ in
 
   horst = callPackage ../tools/networking/horst { };
 
-  host = callPackage ../tools/networking/host { };
+  host = bind.host;
 
   hping = callPackage ../tools/networking/hping { };
 
@@ -9817,6 +9817,7 @@ in
   sabnzbd = callPackage ../servers/sabnzbd { };
 
   bind = callPackage ../servers/dns/bind { };
+  dnsutils = bind.dnsutils;
 
   bird = callPackage ../servers/bird { };
   bird6 = bird.override { enableIPv6 = true; };
