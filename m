From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/30] seadrive-daemon: replace Debian binary with CentOS binary
Date: Mon, 12 Aug 2019 20:14:44 +0000
Message-ID: <66540.patch.e35708fe896b@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/e35708fe896b9a832da0a2431d04517b013f22dd
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and remove binary library dependencies.
The CentOS binary of seadrive-daemon has better compatibility with nix libraries.
---
 .../networking/seadrive-daemon/default.nix    | 24 +++----
 .../lib/deblibcurl/default.nix                | 62 -------------------
 .../lib/deblibldap/default.nix                | 47 --------------
 .../lib/deblibsasl/default.nix                | 40 ------------
 .../seadrive-daemon/lib/deblibssl/default.nix | 41 ------------
 5 files changed, 12 insertions(+), 202 deletions(-)
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index fb27ea4867bc..db58d6108a36 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -1,10 +1,11 @@
 { autoPatchelfHook
 , callPackage
-, dpkg
 , fetchurl
 , lib
+, rpmextract
 , stdenv
 # Package dependencies
+, curl
 , fuse
 , libsearpc
 , openssl
@@ -12,40 +13,39 @@
 }:
 
 let
-  # seadrive-daemon gives "no version information available" warnings
-  # and runtime errors like
-  # "libcurl failed to GET ... SSL peer certificate or SSH remote key was not OK."
-  # with nixpkgs curl
-  deblibcurl = callPackage ./lib/deblibcurl {};
   # seadrive-daemon specifically looks for libevent-2.0 and fails to build with libevent-2.1
   libevent_2_0 = callPackage ./lib/libevent_2_0 {};
 in stdenv.mkDerivation rec {
-  version = "1.0.6";
+  version = "1.0.7";
   pname = "seadrive-daemon";
 
   src = fetchurl {
-    url = "https://deb.seadrive.org/stretch/pool/main/s/${pname}/${pname}_${version}_amd64.deb";
-    sha256 = "0y1il9wx9bck6zp8pmjyjws4xvaj0bwlnw1prlgfwvjzv731i6rc";
+    url = "https://rpm.seadrive.org/centos7/${pname}_${version}_x86_64.rpm";
+    sha256 = "0c4am8jcjpgh47pag88bf01s77dfyfg3vssv33lm85d68a6mssl7";
   };
 
-  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
+  unpackCmd = "${rpmextract}/bin/rpmextract $src";
 
   nativeBuildInputs = [
     autoPatchelfHook
   ];
 
   buildInputs = [
-    deblibcurl
+    curl
     fuse
     libevent_2_0
     libsearpc
-    openssl
     sqlite
   ];
 
   installPhase = ''
     mkdir --parent $out
     mv * $out/
+
+    # seadrive-daemon looks for 'libssl.so.10' and 'libcrypto.so.10'
+    mkdir $out/lib
+    ln -s ${lib.getLib openssl}/lib/libssl.so.1.0.0 $out/lib/libssl.so.10
+    ln -s ${lib.getLib openssl}/lib/libcrypto.so.1.0.0 $out/lib/libcrypto.so.10
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
deleted file mode 100644
index 537c80e138ad..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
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
-, rtmpdump
-}:
-
-let
-  # deblibcurl "no version information available" warnings with nixpkgs openldap
-  # although it does initially run, the warnings could indicate more subtle errors
-  deblibldap = callPackage ../deblibldap {};
-  # deblibcurl "no version information available" warnings with nixpkgs openssl-chacha
-  # although it does initially run, the warnings could indicate more subtle errors
-  deblibssl = callPackage ../deblibssl {};
-in stdenv.mkDerivation rec {
-  version = "7.52.1";
-  pname = "deblibcurl";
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
-    rtmpdump
-  ];
-
-  # Lib files need to be in $out/lib for autoPatchelfHook and other to find
-  installPhase = ''
-    mkdir --parent $out
-    mv * $out/
-    mv $out/lib/x86_64-linux-gnu/* $out/lib/
-  '';
-
-  meta = {
-    homepage = "https://packages.debian.org/stretch/libcurl3";
-    description = "Easy-to-use client-side URL transfer library (OpenSSL flavour)";
-    platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.curl;
-  };
-}
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
deleted file mode 100644
index 0bc5e75a44b3..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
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
-  # nixpkgs does not have libsasl2.so.2
-  deblibsasl = callPackage ../deblibsasl {};
-in stdenv.mkDerivation rec {
-  version = "2.4.2";
-  pname = "deblibldap";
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
-    mv $out/lib/x86_64-linux-gnu/* $out/lib/
-  '';
-
-  meta = {
-    homepage = "https://packages.debian.org/stretch/libldap-2.4-2";
-    description = "These are the run-time libraries for the OpenLDAP (Lightweight Directory Access Protocol) servers and clients.";
-    platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.openldap;
-  };
-}
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
deleted file mode 100644
index 97beb7e881aa..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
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
-    mv $out/lib/x86_64-linux-gnu/* $out/lib/
-  '';
-
-  meta = {
-    homepage = "https://packages.debian.org/stretch/libsasl2-2";
-    description = "Cyrus SASL - authentication abstraction library";
-    platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.bsdOriginal;
-  };
-}
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix
deleted file mode 100644
index aa7b30ce6981..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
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
