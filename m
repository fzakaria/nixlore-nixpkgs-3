From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/30] seadrive-daemon: add documentation
Date: Mon, 12 Aug 2019 20:14:41 +0000
Message-ID: <66540.patch.ddda59e12709@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/ddda59e12709bb7fc836d917642fa1d3f723d6bf
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seadrive-daemon/default.nix    | 2 +-
 .../networking/seadrive-daemon/lib/deblibcurl/default.nix   | 6 ++++--
 .../networking/seadrive-daemon/lib/deblibldap/default.nix   | 1 +
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index 2266224ad896..fb27ea4867bc 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -17,7 +17,7 @@ let
   # "libcurl failed to GET ... SSL peer certificate or SSH remote key was not OK."
   # with nixpkgs curl
   deblibcurl = callPackage ./lib/deblibcurl {};
-  # seadrive-daemon specifically looks for libevent-2.0 and fails with libevent-2.1
+  # seadrive-daemon specifically looks for libevent-2.0 and fails to build with libevent-2.1
   libevent_2_0 = callPackage ./lib/libevent_2_0 {};
 in stdenv.mkDerivation rec {
   version = "1.0.6";
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
index 88240d2dcbee..537c80e138ad 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibcurl/default.nix
@@ -10,12 +10,15 @@
 , libssh2
 , libpsl
 , nghttp2
-, openssl-chacha
 , rtmpdump
 }:
 
 let
+  # deblibcurl "no version information available" warnings with nixpkgs openldap
+  # although it does initially run, the warnings could indicate more subtle errors
   deblibldap = callPackage ../deblibldap {};
+  # deblibcurl "no version information available" warnings with nixpkgs openssl-chacha
+  # although it does initially run, the warnings could indicate more subtle errors
   deblibssl = callPackage ../deblibssl {};
 in stdenv.mkDerivation rec {
   version = "7.52.1";
@@ -40,7 +43,6 @@ in stdenv.mkDerivation rec {
     libpsl
     libssh2
     nghttp2
-    #openssl-chacha
     rtmpdump
   ];
 
diff --git a/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix b/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
index 0f909fe2f391..0bc5e75a44b3 100644
--- a/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/lib/deblibldap/default.nix
@@ -9,6 +9,7 @@
 }:
 
 let
+  # nixpkgs does not have libsasl2.so.2
   deblibsasl = callPackage ../deblibsasl {};
 in stdenv.mkDerivation rec {
   version = "2.4.2";
