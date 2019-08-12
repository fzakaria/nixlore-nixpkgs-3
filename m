From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/30] seadrive-daemon: replace deblibssl with openssl
Date: Mon, 12 Aug 2019 20:14:40 +0000
Message-ID: <66540.patch.6524c35cfbad@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/6524c35cfbad738cdbe34c6ab2ffd024fc3ec38d
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A second examination shows that seadrive-daemon does not directly
require deblibssl.
---
 pkgs/applications/networking/seadrive-daemon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index da1a3584e36d..2266224ad896 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -7,6 +7,7 @@
 # Package dependencies
 , fuse
 , libsearpc
+, openssl
 , sqlite
 }:
 
@@ -16,7 +17,6 @@ let
   # "libcurl failed to GET ... SSL peer certificate or SSH remote key was not OK."
   # with nixpkgs curl
   deblibcurl = callPackage ./lib/deblibcurl {};
-  deblibssl = callPackage ./lib/deblibssl {};
   # seadrive-daemon specifically looks for libevent-2.0 and fails with libevent-2.1
   libevent_2_0 = callPackage ./lib/libevent_2_0 {};
 in stdenv.mkDerivation rec {
@@ -36,10 +36,10 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     deblibcurl
-    deblibssl
     fuse
     libevent_2_0
     libsearpc
+    openssl
     sqlite
   ];
 
