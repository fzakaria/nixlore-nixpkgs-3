From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] seadrive-gui,seadrive-daemon: remove unnecessary name
Date: Mon, 12 Aug 2019 20:14:35 +0000
Message-ID: <66540.patch.a7fc2fae54b9@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/a7fc2fae54b9a10f44a5d4a4742c386cfc88e423
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

name is automatically set when pname and version are set
---
 pkgs/applications/networking/seadrive-daemon/default.nix    | 1 -
 .../networking/seadrive-daemon/lib/deblibcurl/default.nix   | 1 -
 .../networking/seadrive-daemon/lib/deblibldap/default.nix   | 1 -
 .../networking/seadrive-daemon/lib/deblibsasl/default.nix   | 1 -
 .../networking/seadrive-daemon/lib/deblibssl/default.nix    | 1 -
 .../networking/seadrive-daemon/lib/libevent_2_0/default.nix | 6 +++---
 pkgs/applications/networking/seadrive-gui/default.nix       | 1 -
 7 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index fef239478d14..2793124c16f3 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -17,7 +17,6 @@ let
 in stdenv.mkDerivation rec {
   version = "1.0.6";
   pname = "seadrive-daemon";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://deb.seadrive.org/stretch/pool/main/s/${pname}/${pname}_${version}_amd64.deb";
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
index 0232e063b7e3..88240d2dcbee 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
@@ -20,7 +20,6 @@ let
 in stdenv.mkDerivation rec {
   version = "7.52.1";
   pname = "deblibcurl";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://ftp.us.debian.org/debian/pool/main/c/curl/libcurl3_7.52.1-5+deb9u9_amd64.deb";
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
index 4931a92717bd..0f909fe2f391 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
@@ -13,7 +13,6 @@ let
 in stdenv.mkDerivation rec {
   version = "2.4.2";
   pname = "deblibldap";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://ftp.us.debian.org/debian/pool/main/o/openldap/libldap-2.4-2_2.4.44+dfsg-5+deb9u2_amd64.deb";
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
index 84cab9726735..97beb7e881aa 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibsasl/default.nix
@@ -9,7 +9,6 @@
 stdenv.mkDerivation rec {
   version = "2.1.27";
   pname = "deblibsasl";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://ftp.us.debian.org/debian/pool/main/c/cyrus-sasl2/libsasl2-2_2.1.27~101-g0780600+dfsg-3_amd64.deb";
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix
index bf5aa6944933..aa7b30ce6981 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibssl/default.nix
@@ -10,7 +10,6 @@
 stdenv.mkDerivation rec {
   version = "1.0.2";
   pname = "deblibssl";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://security.debian.org/debian-security/pool/updates/main/o/openssl1.0/libssl1.0.2_1.0.2s-1~deb9u1_amd64.deb";
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix
index d2ba84bb5dd9..db3098d3c3c7 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/libevent_2_0/default.nix
@@ -1,8 +1,8 @@
 { stdenv, fetchurl, openssl, findutils }:
 
-let version = "2.0.22"; in
-stdenv.mkDerivation {
-  name = "libevent-${version}";
+stdenv.mkDerivation rec {
+  version = "2.0.22";
+  pname = "libevent";
 
   src = fetchurl {
     url = "https://github.com/libevent/libevent/releases/download/release-${version}-stable/libevent-${version}-stable.tar.gz";
diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
index b9178d0f2161..a419ee14d6e3 100644
--- a/pkgs/applications/networking/seadrive-gui/default.nix
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -17,7 +17,6 @@
 stdenv.mkDerivation rec {
   pname = "seadrive-gui";
   version = "1.0.7";
-  name = "${pname}-${version}";
 
   src = fetchFromGitHub {
     owner = "haiwen";
