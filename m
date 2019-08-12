From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/30] seadrive-daemon: downgrade to Debian stretch version
Date: Mon, 12 Aug 2019 20:14:26 +0000
Message-ID: <66540.patch.60491a20fc7b@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/60491a20fc7b28c885eca7017c5680d95c4f8cae
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix errors with glibc
Debian buster version is built with a newer version of glibc than NixOS
has
---
 .../deblibcurl/deblibldap/deblibc/default.nix | 41 ------------------
 .../deblibldap/deblibsasl/default.nix         |  9 ++--
 .../deblibcurl/deblibldap/default.nix         |  8 ++--
 .../seadrive-daemon/deblibcurl/default.nix    | 16 +++----
 .../seadrive-daemon/deblibssl/default.nix     | 42 +++++++++++++++++++
 .../networking/seadrive-daemon/default.nix    | 16 +++----
 6 files changed, 68 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibc/default.nix
 create mode 100644 pkgs/applications/networking/seadrive-daemon/deblibssl/default.nix

diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibc/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibc/default.nix
deleted file mode 100644
index 9d113baaed4c..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibc/default.nix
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
-  version = "6.2.28";
-  pname = "deblibc";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "http://ftp.us.debian.org/debian/pool/main/g/glibc/libc6_2.28-10_amd64.deb";
-    sha256 = "0yas35kmdxwax2v628hm9zc15px11qc0178m6f34ynaz30kkww3g";
-  };
-
-  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc ./out";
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
-    mv $out/lib64/* $out/lib/
-  '';
-
-  meta = {
-    homepage = "https://packages.debian.org/buster/libc6";
-    description = "GNU C Library: Shared libraries";
-    platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.lgpl21Plus;
-  };
-}
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix
index 2f6ef37c9717..7c8dc35a875b 100644
--- a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/deblibsasl/default.nix
@@ -7,13 +7,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.4.2";
+  version = "2.1.27";
   pname = "deblibsasl";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "http://ftp.us.debian.org/debian/pool/main/c/cyrus-sasl2/libsasl2-2_2.1.27+dfsg-1_amd64.deb";
-    sha256 = "0mdn1r4gz6dmx51fm8pqwdrh5k9djrvy6dhv18ia4xn4jfqnz1ym";
+    url = "http://ftp.us.debian.org/debian/pool/main/c/cyrus-sasl2/libsasl2-2_2.1.27~101-g0780600+dfsg-3_amd64.deb";
+    sha256 = "1vd49bwng8pz0dn7aqry6hr26ymp7bmpcih8fl2vdmjp4916vjjz";
+    name = "libsasl2-2_2.1.27-101-g0780600+dfsg-3_amd64.deb";
   };
 
   unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
@@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://packages.debian.org/buster/libsasl2-2";
+    homepage = "https://packages.debian.org/stretch/libsasl2-2";
     description = "Cyrus SASL - authentication abstraction library";
     platforms = [ "x86_64-linux" ];
     license = stdenv.lib.licenses.bsdOriginal;
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
index b436e2fe49f6..e49318d977d1 100644
--- a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
@@ -9,7 +9,6 @@
 }:
 
 let
-  deblibc = callPackage ./deblibc {};
   deblibsasl = callPackage ./deblibsasl {};
 in stdenv.mkDerivation rec {
   version = "2.4.2";
@@ -17,8 +16,8 @@ in stdenv.mkDerivation rec {
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "http://ftp.us.debian.org/debian/pool/main/o/openldap/libldap-2.4-2_2.4.47+dfsg-3_amd64.deb";
-    sha256 = "074wba8iq08wa78ry1ys904l2rd7hv02g7qvp6b9b6s49c40jkaa";
+    url = "http://ftp.us.debian.org/debian/pool/main/o/openldap/libldap-2.4-2_2.4.44+dfsg-5+deb9u2_amd64.deb";
+    sha256 = "1nk9j4a92ab9wqz76vd74m4mfkp6h2qcaly8sp9zavlwbbrwvgsp";
   };
 
   unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
@@ -28,7 +27,6 @@ in stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    deblibc
     deblibsasl
     gnutls
   ];
@@ -41,7 +39,7 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://packages.debian.org/buster/libldap-2.4-2";
+    homepage = "https://packages.debian.org/stretch/libldap-2.4-2";
     description = "These are the run-time libraries for the OpenLDAP (Lightweight Directory Access Protocol) servers and clients.";
     platforms = [ "x86_64-linux" ];
     license = stdenv.lib.licenses.openldap;
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix
index d2770ed7d8cd..5af696c43917 100644
--- a/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/deblibcurl/default.nix
@@ -10,20 +10,21 @@
 , libssh2
 , libpsl
 , nghttp2
-, openssl_1_1
+, openssl-chacha
 , rtmpdump
 }:
 
 let
   deblibldap = callPackage ./deblibldap {};
+  deblibssl = callPackage ../deblibssl {};
 in stdenv.mkDerivation rec {
-  version = "7.64.0";
+  version = "7.52.1";
   pname = "deblibcurl";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "http://ftp.us.debian.org/debian/pool/main/c/curl/libcurl4_7.64.0-4_amd64.deb";
-    sha256 = "142cwmsl8iwq9hkh7w2lncywgf95i9nbja9a6kjbd6zfy4gi5gdi";
+    url = "http://ftp.us.debian.org/debian/pool/main/c/curl/libcurl3_7.52.1-5+deb9u9_amd64.deb";
+    sha256 = "0dwn9b6l6z9saig4il64apxqwgcln76p5wm0hf65i4vnm545gigq";
   };
 
   unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
@@ -33,13 +34,14 @@ in stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    deblibldap
+    deblibssl
     e2fsprogs
     krb5
     libpsl
     libssh2
     nghttp2
-    deblibldap
-    openssl_1_1
+    #openssl-chacha
     rtmpdump
   ];
 
@@ -51,7 +53,7 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://packages.debian.org/buster/libcurl4";
+    homepage = "https://packages.debian.org/stretch/libcurl3";
     description = "Easy-to-use client-side URL transfer library (OpenSSL flavour)";
     platforms = [ "x86_64-linux" ];
     license = stdenv.lib.licenses.curl;
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibssl/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibssl/default.nix
new file mode 100644
index 000000000000..bf5aa6944933
--- /dev/null
+++ b/pkgs/applications/networking/seadrive-daemon/deblibssl/default.nix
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
diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index a9b36cdcb0f8..bc10fd28b24d 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -5,24 +5,26 @@
 , lib
 , stdenv
 # Package dependencies
-, curl
 , fuse
-, libevent
 , libsearpc
-, openssl_1_1
 , sqlite
 }:
 
 let
   deblibcurl = callPackage ./deblibcurl {};
+  deblibssl = callPackage ./deblibssl {};
+  libevent_2_0 = callPackage (fetchurl {
+    url = "https://github.com/NixOS/nixpkgs/raw/3be19de8e4eba036d1c6ae81295beee1871a7fef~1/pkgs/development/libraries/libevent/default.nix";
+    sha256 = "07x7i3bsm8xngap2baivbza0fnj3jalmfq57avymzfyqy17sb2j4";
+  }) {};
 in stdenv.mkDerivation rec {
   version = "1.0.6";
   pname = "seadrive-daemon";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://deb.seadrive.org/buster/pool/main/s/${pname}/${pname}_${version}_amd64.deb";
-    sha256 = "1rhh1s1627w74l2bsw6pmnid7h2rjsii2ng8qhw9wa8q6g1xc0yp";
+    url = "https://deb.seadrive.org/stretch/pool/main/s/${pname}/${pname}_${version}_amd64.deb";
+    sha256 = "0y1il9wx9bck6zp8pmjyjws4xvaj0bwlnw1prlgfwvjzv731i6rc";
   };
 
   unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
@@ -33,10 +35,10 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     deblibcurl
+    deblibssl
     fuse
-    libevent
+    libevent_2_0
     libsearpc
-    openssl_1_1
     sqlite
   ];
 
