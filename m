From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] electrum: optional text UI
Date: Tue, 31 Mar 2015 20:34:14 +0000
Message-ID: <7110.patch.f6cbccb0c51b@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/f6cbccb0c51b05ff9e6c3ff8278581e2245432a5
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 9f19be905436..de6be88fb68a 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, pythonPackages
 , enableTrezor ? false
 , enableQt4 ? true
+, enableTextUi ? false
 }:
 
 pythonPackages.buildPythonPackage rec {
@@ -27,7 +28,8 @@ pythonPackages.buildPythonPackage rec {
     tlslite
   ]
   ++ stdenv.lib.optional enableTrezor trezor
-  ++ stdenv.lib.optional enableQt4 pyqt4;
+  ++ stdenv.lib.optional enableQt4 pyqt4
+  ++ stdenv.lib.optional enableTextUi python.modules.curses;
 
   preInstall = ''
     mkdir -p $out/share
