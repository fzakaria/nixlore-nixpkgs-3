From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] seadrive-daemon: remove unnecessary debgnutls
Date: Mon, 12 Aug 2019 20:14:25 +0000
Message-ID: <66540.patch.cb33e2f9bbe8@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/cb33e2f9bbe80b1ad130d1050ebb1f0edbfe759d
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deblibldap/debgnutls/default.nix          | 53 -------------------
 .../deblibcurl/deblibldap/default.nix         |  4 +-
 2 files changed, 2 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/debgnutls/default.nix

diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/debgnutls/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/debgnutls/default.nix
deleted file mode 100644
index 31e498a3e055..000000000000
--- a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/debgnutls/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ autoPatchelfHook
-, dpkg
-, fetchurl
-, lib
-, stdenv
-# Package dependencies
-, gmp5
-, libidn2
-, libunistring
-, libtasn1
-, nettle
-, p11-kit
-}:
-
-stdenv.mkDerivation rec {
-  version = "3.6.7";
-  pname = "debgnutls";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "http://ftp.us.debian.org/debian/pool/main/g/gnutls28/libgnutls30_3.6.7-4_amd64.deb";
-    sha256 = "1kjkn2hx1iakhyrdv8780h484vvm5akvk0pb87ffaaxi9wv4qxvc";
-  };
-
-  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    gmp5
-    libidn2
-    libunistring
-    libtasn1
-    nettle
-    p11-kit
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
-    homepage = "https://packages.debian.org/buster/libgnutls30";
-    description = "GnuTLS is a portable library which implements the Transport Layer Security (TLS 1.0, 1.1, 1.2, 1.3) and Datagram Transport Layer Security (DTLS 1.0, 1.2) protocols. ";
-    platforms = [ "x86_64-linux" ];
-    license = stdenv.lib.licenses.openldap;
-  };
-}
diff --git a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
index 7155147fadec..b436e2fe49f6 100644
--- a/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/deblibcurl/deblibldap/default.nix
@@ -5,11 +5,11 @@
 , lib
 , stdenv
 # Package dependencies
+, gnutls
 }:
 
 let
   deblibc = callPackage ./deblibc {};
-  debgnutls = callPackage ./debgnutls {};
   deblibsasl = callPackage ./deblibsasl {};
 in stdenv.mkDerivation rec {
   version = "2.4.2";
@@ -29,8 +29,8 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     deblibc
-    debgnutls
     deblibsasl
+    gnutls
   ];
 
   # Lib files need to be in $out/lib for autoPatchelfHook and other to find
