From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] electrum: make Qt4 optional
Date: Tue, 31 Mar 2015 20:34:13 +0000
Message-ID: <7110.patch.927e64417171@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/927e64417171680fab050b7de82117c5f9eb6cdb
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 61686d84d78e..9f19be905436 100644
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
@@ -18,12 +21,13 @@ pythonPackages.buildPythonPackage rec {
     pyasn1
     pyasn1-modules
     pycrypto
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
