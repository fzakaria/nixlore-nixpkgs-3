From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] electrum: optional text UI
Date: Mon, 30 Mar 2015 22:18:55 +0000
Message-ID: <7094.patch.54c3a7c0af6d@nixpkgs.nixlore.dev>
In-Reply-To: <7094@nixpkgs.nixlore.dev>
References: <7094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7094/commits/54c3a7c0af6dab8d16df89bd0878cf9687d5059a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix             | 1 +
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index c12ee0b5b99f..c4796869131c 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, pythonPackages
 , enableTrezor ? false
 , enableQt4 ? true
+, enableTextUi ? false
 }:
 
 pythonPackages.buildPythonPackage rec {
@@ -26,7 +27,8 @@ pythonPackages.buildPythonPackage rec {
     tlslite
   ]
   ++ stdenv.lib.optional enableTrezor trezor
-  ++ stdenv.lib.optional enableQt4 pyqt4;
+  ++ stdenv.lib.optional enableQt4 pyqt4
+  ++ stdenv.lib.optional enableTextUi python.modules.curses;
 
   preInstall = ''
     mkdir -p $out/share
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 269bf14180d2..e9c6156311b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9942,6 +9942,7 @@ let
   electrum = callPackage ../applications/misc/electrum {
     enableTrezor = config.electrum.enableTrezor or false;
     enableQt4 = config.electrum.enableQt4 or true;
+    enableTextUi = config.electrum.enableTextUi or false;
   };
 
   elinks = callPackage ../applications/networking/browsers/elinks { };
