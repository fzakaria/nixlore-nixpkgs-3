From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] seadrive-daemon: replace curl with Debian libcurl
Date: Mon, 12 Aug 2019 20:14:24 +0000
Message-ID: <66540.patch.14e446353790@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/14e446353790d151f9e85b7b146988a05da2c095
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And various Debian libcurl requirements with Debian versions
To fix library version mismatch errors
---
 .../deblibldap/debgnutls/default.nix          | 53 +++++++++++++++++
 .../deblibcurl/deblibldap/deblibc/default.nix | 41 +++++++++++++
 .../deblibldap/deblibsasl/default.nix         | 40 +++++++++++++
 .../deblibcurl/deblibldap/default.nix         | 49 +++++++++++++++
 .../seadrive-daemon/deblibcurl/default.nix    | 59 +++++++++++++++++++
 .../networking/seadrive-daemon/default.nix    |  6 +-
 6 files changed, 246 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/debgnutls/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibc/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix

diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/debgnutls/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/debgnutls/default.nix
new file mode 100644
index 000000000000..31e498a3e055
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/debgnutls/default.nix
@@ -0,0 +1,53 @@
+{ autoPatchelfHook
+, dpkg
+, fetchurl
+, lib
+, stdenv
+# Package dependencies
+, gmp5
+, libidn2
+, libunistring
+, libtasn1
+, nettle
+, p11-kit
+}:
+
+stdenv.mkDerivation rec {
+  version = "3.6.7";
+  pname = "debgnutls";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://ftp.us.debian.org/debian/pool/main/g/gnutls28/libgnutls30_3.6.7-4_amd64.deb";
+    sha256 = "1kjkn2hx1iakhyrdv8780h484vvm5akvk0pb87ffaaxi9wv4qxvc";
+  };
+
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    gmp5
+    libidn2
+    libunistring
+    libtasn1
+    nettle
+    p11-kit
+  ];
+
+  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
+  installPhase = ''
+    mkdir --parent $out
+    mv * $out/
+    cp $out/lib/x86_64-linux-gnu/* $out/lib/
+  '';
+
+  meta = {
+    homepage = "https://packages.debian.org/buster/libgnutls30";
+    description = "GnuTLS is a portable library which implements the Transport Layer Security (TLS 1.0, 1.1, 1.2, 1.3) and Datagram Transport Layer Security (DTLS 1.0, 1.2) protocols. ";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.openldap;
+  };
+}
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibc/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibc/default.nix
new file mode 100644
index 000000000000..9d113baaed4c
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibc/default.nix
@@ -0,0 +1,41 @@
+{ autoPatchelfHook
+, dpkg
+, fetchurl
+, lib
+, stdenv
+# Package dependencies
+}:
+
+stdenv.mkDerivation rec {
+  version = "6.2.28";
+  pname = "deblibc";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://ftp.us.debian.org/debian/pool/main/g/glibc/libc6_2.28-10_amd64.deb";
+    sha256 = "0yas35kmdxwax2v628hm9zc15px11qc0178m6f34ynaz30kkww3g";
+  };
+
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc ./out";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [ ];
+
+  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
+  installPhase = ''
+    mkdir --parent $out
+    mv * $out/
+    mv $out/lib/x86_64-linux-gnu/* $out/lib/
+    mv $out/lib64/* $out/lib/
+  '';
+
+  meta = {
+    homepage = "https://packages.debian.org/buster/libc6";
+    description = "GNU C Library: Shared libraries";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.lgpl21Plus;
+  };
+}
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix
new file mode 100644
index 000000000000..2f6ef37c9717
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix
@@ -0,0 +1,40 @@
+{ autoPatchelfHook
+, dpkg
+, fetchurl
+, lib
+, stdenv
+# Package dependencies
+}:
+
+stdenv.mkDerivation rec {
+  version = "2.4.2";
+  pname = "deblibsasl";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://ftp.us.debian.org/debian/pool/main/c/cyrus-sasl2/libsasl2-2_2.1.27+dfsg-1_amd64.deb";
+    sha256 = "0mdn1r4gz6dmx51fm8pqwdrh5k9djrvy6dhv18ia4xn4jfqnz1ym";
+  };
+
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [ ];
+
+  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
+  installPhase = ''
+    mkdir --parent $out
+    mv * $out/
+    cp $out/lib/x86_64-linux-gnu/* $out/lib/
+  '';
+
+  meta = {
+    homepage = "https://packages.debian.org/buster/libsasl2-2";
+    description = "Cyrus SASL - authentication abstraction library";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.bsdOriginal;
+  };
+}
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
new file mode 100644
index 000000000000..7155147fadec
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
@@ -0,0 +1,49 @@
+{ autoPatchelfHook
+, callPackage
+, dpkg
+, fetchurl
+, lib
+, stdenv
+# Package dependencies
+}:
+
+let
+  deblibc = callPackage ./deblibc {};
+  debgnutls = callPackage ./debgnutls {};
+  deblibsasl = callPackage ./deblibsasl {};
+in stdenv.mkDerivation rec {
+  version = "2.4.2";
+  pname = "deblibldap";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://ftp.us.debian.org/debian/pool/main/o/openldap/libldap-2.4-2_2.4.47+dfsg-3_amd64.deb";
+    sha256 = "074wba8iq08wa78ry1ys904l2rd7hv02g7qvp6b9b6s49c40jkaa";
+  };
+
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    deblibc
+    debgnutls
+    deblibsasl
+  ];
+
+  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
+  installPhase = ''
+    mkdir --parent $out
+    mv * $out/
+    cp $out/lib/x86_64-linux-gnu/* $out/lib/
+  '';
+
+  meta = {
+    homepage = "https://packages.debian.org/buster/libldap-2.4-2";
+    description = "These are the run-time libraries for the OpenLDAP (Lightweight Directory Access Protocol) servers and clients.";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.openldap;
+  };
+}
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix
new file mode 100644
index 000000000000..d2770ed7d8cd
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix
@@ -0,0 +1,59 @@
+{ autoPatchelfHook
+, callPackage
+, dpkg
+, fetchurl
+, lib
+, stdenv
+# Package dependencies
+, e2fsprogs
+, krb5
+, libssh2
+, libpsl
+, nghttp2
+, openssl_1_1
+, rtmpdump
+}:
+
+let
+  deblibldap = callPackage ./deblibldap {};
+in stdenv.mkDerivation rec {
+  version = "7.64.0";
+  pname = "deblibcurl";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://ftp.us.debian.org/debian/pool/main/c/curl/libcurl4_7.64.0-4_amd64.deb";
+    sha256 = "142cwmsl8iwq9hkh7w2lncywgf95i9nbja9a6kjbd6zfy4gi5gdi";
+  };
+
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    e2fsprogs
+    krb5
+    libpsl
+    libssh2
+    nghttp2
+    deblibldap
+    openssl_1_1
+    rtmpdump
+  ];
+
+  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
+  installPhase = ''
+    mkdir --parent $out
+    mv * $out/
+    cp $out/lib/x86_64-linux-gnu/* $out/lib/
+  '';
+
+  meta = {
+    homepage = "https://packages.debian.org/buster/libcurl4";
+    description = "Easy-to-use client-side URL transfer library (OpenSSL flavour)";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.curl;
+  };
+}
diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index 795816edb1fe..a9b36cdcb0f8 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -13,7 +13,9 @@
 , sqlite
 }:
 
-stdenv.mkDerivation rec {
+let
+  deblibcurl = callPackage ./deblibcurl {};
+in stdenv.mkDerivation rec {
   version = "1.0.6";
   pname = "seadrive-daemon";
   name = "${pname}-${version}";
@@ -30,7 +32,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    curl
+    deblibcurl
     fuse
     libevent
     libsearpc
