From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] electrum: make Qt4 optional
Date: Mon, 30 Mar 2015 22:18:54 +0000
Message-ID: <7094.patch.4189128aa8b7@nixpkgs.nixlore.dev>
In-Reply-To: <7094@nixpkgs.nixlore.dev>
References: <7094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7094/commits/4189128aa8b7b9aade0dce0359319b468e9dcace
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index fb438355c242..c12ee0b5b99f 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, fetchurl, pythonPackages, enableTrezor ? false }:
+{ stdenv, fetchurl, pythonPackages
+, enableTrezor ? false
+, enableQt4 ? true
+}:
 
 pythonPackages.buildPythonPackage rec {
   namePrefix = "";
@@ -17,12 +20,13 @@ pythonPackages.buildPythonPackage rec {
     protobuf
     pyasn1
     pyasn1-modules
-    pyqt4
     qrcode
     requests
     slowaes
     tlslite
-  ] ++ stdenv.lib.optional enableTrezor trezor;
+  ]
+  ++ stdenv.lib.optional enableTrezor trezor
+  ++ stdenv.lib.optional enableQt4 pyqt4;
 
   preInstall = ''
     mkdir -p $out/share
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4eefd2137f8..269bf14180d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9941,6 +9941,7 @@ let
 
   electrum = callPackage ../applications/misc/electrum {
     enableTrezor = config.electrum.enableTrezor or false;
+    enableQt4 = config.electrum.enableQt4 or true;
   };
 
   elinks = callPackage ../applications/networking/browsers/elinks { };
