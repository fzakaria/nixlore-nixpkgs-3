From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/30] seadrive-daemon: flatten library directories
Date: Mon, 12 Aug 2019 20:14:27 +0000
Message-ID: <66540.patch.c95a31211c1a@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/c95a31211c1a71b5a0dab7c26fed33378764499c
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nested directories were more difficult to follow and odd when a library
is used by multiple packages
---
 .../deblibldap/deblibsasl/default.nix         | 41 -------------
 .../deblibcurl/deblibldap/default.nix         | 47 --------------
 .../seadrive-daemon/deblibcurl/default.nix    | 61 -------------------
 .../seadrive-daemon/deblibssl/default.nix     | 42 -------------
 .../networking/seadrive-daemon/default.nix    |  4 +-
 .../lib/deblibcurl/default.nix                | 61 +++++++++++++++++++
 .../lib/deblibldap/default.nix                | 47 ++++++++++++++
 .../lib/deblibsasl/default.nix                | 41 +++++++++++++
 .../seadrive-daemon/lib/deblibssl/default.nix | 42 +++++++++++++
 9 files changed, 193 insertions(+), 193 deletions(-)
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/deblibssl/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix

diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix
deleted file mode 100644
index 7c8dc35a875b..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ autoPatchelfHook
-, dpkg
-, fetchurl
-, lib
-, stdenv
-# Package dependencies
-}:
-
-stdenv.mkDerivation rec {
-  version = "2.1.27";
-  pname = "deblibsasl";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "http://ftp.us.debian.org/debian/pool/main/c/cyrus-sasl2/libsasl2-2_2.1.27~101-g0780600+dfsg-3_amd64.deb";
-    sha256 = "1vd49bwng8pz0dn7aqry6hr26ymp7bmpcih8fl2vdmjp4916vjjz";
-    name = "libsasl2-2_2.1.27-101-g0780600+dfsg-3_amd64.deb";
-  };
-
-  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [ ];
-
-  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
-  installPhase = ''
-    mkdir --parent $out
-    mv * $out/
-    cp $out/lib/x86_64-linux-gnu/* $out/lib/
-  '';
-
-  meta = {
-    homepage = "https://packages.debian.org/stretch/libsasl2-2";
-    description = "Cyrus SASL - authentication abstraction library";
-    platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.bsdOriginal;
-  };
-}
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
deleted file mode 100644
index e49318d977d1..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ autoPatchelfHook
-, callPackage
-, dpkg
-, fetchurl
-, lib
-, stdenv
-# Package dependencies
-, gnutls
-}:
-
-let
-  deblibsasl = callPackage ./deblibsasl {};
-in stdenv.mkDerivation rec {
-  version = "2.4.2";
-  pname = "deblibldap";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "http://ftp.us.debian.org/debian/pool/main/o/openldap/libldap-2.4-2_2.4.44+dfsg-5+deb9u2_amd64.deb";
-    sha256 = "1nk9j4a92ab9wqz76vd74m4mfkp6h2qcaly8sp9zavlwbbrwvgsp";
-  };
-
-  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    deblibsasl
-    gnutls
-  ];
-
-  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
-  installPhase = ''
-    mkdir --parent $out
-    mv * $out/
-    cp $out/lib/x86_64-linux-gnu/* $out/lib/
-  '';
-
-  meta = {
-    homepage = "https://packages.debian.org/stretch/libldap-2.4-2";
-    description = "These are the run-time libraries for the OpenLDAP (Lightweight Directory Access Protocol) servers and clients.";
-    platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.openldap;
-  };
-}
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix
deleted file mode 100644
index 5af696c43917..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ autoPatchelfHook
-, callPackage
-, dpkg
-, fetchurl
-, lib
-, stdenv
-# Package dependencies
-, e2fsprogs
-, krb5
-, libssh2
-, libpsl
-, nghttp2
-, openssl-chacha
-, rtmpdump
-}:
-
-let
-  deblibldap = callPackage ./deblibldap {};
-  deblibssl = callPackage ../deblibssl {};
-in stdenv.mkDerivation rec {
-  version = "7.52.1";
-  pname = "deblibcurl";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "http://ftp.us.debian.org/debian/pool/main/c/curl/libcurl3_7.52.1-5+deb9u9_amd64.deb";
-    sha256 = "0dwn9b6l6z9saig4il64apxqwgcln76p5wm0hf65i4vnm545gigq";
-  };
-
-  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    deblibldap
-    deblibssl
-    e2fsprogs
-    krb5
-    libpsl
-    libssh2
-    nghttp2
-    #openssl-chacha
-    rtmpdump
-  ];
-
-  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
-  installPhase = ''
-    mkdir --parent $out
-    mv * $out/
-    cp $out/lib/x86_64-linux-gnu/* $out/lib/
-  '';
-
-  meta = {
-    homepage = "https://packages.debian.org/stretch/libcurl3";
-    description = "Easy-to-use client-side URL transfer library (OpenSSL flavour)";
-    platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.curl;
-  };
-}
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibssl/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibssl/default.nix
deleted file mode 100644
index bf5aa6944933..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/deblibssl/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ autoPatchelfHook
-, callPackage
-, dpkg
-, fetchurl
-, lib
-, stdenv
-# Package dependencies
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.0.2";
-  pname = "deblibssl";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "http://security.debian.org/debian-security/pool/updates/main/o/openssl1.0/libssl1.0.2_1.0.2s-1~deb9u1_amd64.deb";
-    sha256 = "0g3zkmrbiq6dgn16kmm70dgnh16mlfj3r8kpmivf5sggmh9b6228";
-    name = "libssl1.0.2_1.0.2s-1-deb9u1_amd64.deb";
-  };
-
-  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [ ];
-
-  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
-  installPhase = ''
-    mkdir --parent $out
-    mv * $out/
-    mv $out/lib/x86_64-linux-gnu/* $out/lib/
-  '';
-
-  meta = {
-    homepage = "https://packages.debian.org/stretch/libssl1.0.2";
-    description = "Secure Sockets Layer toolkit - shared libraries";
-    platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.openssl;
-  };
-}
diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index bc10fd28b24d..407d02a28587 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -11,8 +11,8 @@
 }:
 
 let
-  deblibcurl = callPackage ./deblibcurl {};
-  deblibssl = callPackage ./deblibssl {};
+  deblibcurl = callPackage ./lib/deblibcurl {};
+  deblibssl = callPackage ./lib/deblibssl {};
   libevent_2_0 = callPackage (fetchurl {
     url = "https://github.com/NixOS/nixpkgs/raw/3be19de8e4eba036d1c6ae81295beee1871a7fef~1/pkgs/development/libraries/libevent/default.nix";
     sha256 = "07x7i3bsm8xngap2baivbza0fnj3jalmfq57avymzfyqy17sb2j4";
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
new file mode 100644
index 000000000000..3cce92258180
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
@@ -0,0 +1,61 @@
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
+, openssl-chacha
+, rtmpdump
+}:
+
+let
+  deblibldap = callPackage ../deblibldap {};
+  deblibssl = callPackage ../deblibssl {};
+in stdenv.mkDerivation rec {
+  version = "7.52.1";
+  pname = "deblibcurl";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://ftp.us.debian.org/debian/pool/main/c/curl/libcurl3_7.52.1-5+deb9u9_amd64.deb";
+    sha256 = "0dwn9b6l6z9saig4il64apxqwgcln76p5wm0hf65i4vnm545gigq";
+  };
+
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    deblibldap
+    deblibssl
+    e2fsprogs
+    krb5
+    libpsl
+    libssh2
+    nghttp2
+    #openssl-chacha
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
+    homepage = "https://packages.debian.org/stretch/libcurl3";
+    description = "Easy-to-use client-side URL transfer library (OpenSSL flavour)";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.curl;
+  };
+}
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
new file mode 100644
index 000000000000..ece26548d40b
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
@@ -0,0 +1,47 @@
+{ autoPatchelfHook
+, callPackage
+, dpkg
+, fetchurl
+, lib
+, stdenv
+# Package dependencies
+, gnutls
+}:
+
+let
+  deblibsasl = callPackage ../deblibsasl {};
+in stdenv.mkDerivation rec {
+  version = "2.4.2";
+  pname = "deblibldap";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://ftp.us.debian.org/debian/pool/main/o/openldap/libldap-2.4-2_2.4.44+dfsg-5+deb9u2_amd64.deb";
+    sha256 = "1nk9j4a92ab9wqz76vd74m4mfkp6h2qcaly8sp9zavlwbbrwvgsp";
+  };
+
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    deblibsasl
+    gnutls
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
+    homepage = "https://packages.debian.org/stretch/libldap-2.4-2";
+    description = "These are the run-time libraries for the OpenLDAP (Lightweight Directory Access Protocol) servers and clients.";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.openldap;
+  };
+}
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
new file mode 100644
index 000000000000..7c8dc35a875b
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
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
+  version = "2.1.27";
+  pname = "deblibsasl";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://ftp.us.debian.org/debian/pool/main/c/cyrus-sasl2/libsasl2-2_2.1.27~101-g0780600+dfsg-3_amd64.deb";
+    sha256 = "1vd49bwng8pz0dn7aqry6hr26ymp7bmpcih8fl2vdmjp4916vjjz";
+    name = "libsasl2-2_2.1.27-101-g0780600+dfsg-3_amd64.deb";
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
+    homepage = "https://packages.debian.org/stretch/libsasl2-2";
+    description = "Cyrus SASL - authentication abstraction library";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.bsdOriginal;
+  };
+}
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix
new file mode 100644
index 000000000000..bf5aa6944933
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix
@@ -0,0 +1,42 @@
+{ autoPatchelfHook
+, callPackage
+, dpkg
+, fetchurl
+, lib
+, stdenv
+# Package dependencies
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.0.2";
+  pname = "deblibssl";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://security.debian.org/debian-security/pool/updates/main/o/openssl1.0/libssl1.0.2_1.0.2s-1~deb9u1_amd64.deb";
+    sha256 = "0g3zkmrbiq6dgn16kmm70dgnh16mlfj3r8kpmivf5sggmh9b6228";
+    name = "libssl1.0.2_1.0.2s-1-deb9u1_amd64.deb";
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
+    mv $out/lib/x86_64-linux-gnu/* $out/lib/
+  '';
+
+  meta = {
+    homepage = "https://packages.debian.org/stretch/libssl1.0.2";
+    description = "Secure Sockets Layer toolkit - shared libraries";
+    platforms = [ "x86_64-linux" ];
+    license = stdenv.lib.licenses.openssl;
+  };
+}
