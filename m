From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] electrum: TREZOR implicitly enable PyQt4
Date: Tue, 31 Mar 2015 20:34:15 +0000
Message-ID: <7110.patch.ff07f3aad5ae@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/ff07f3aad5aeb9df7c32c2dcf0246d0fccaa76d5
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index de6be88fb68a..1a579e905219 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -28,7 +28,7 @@ pythonPackages.buildPythonPackage rec {
     tlslite
   ]
   ++ stdenv.lib.optional enableTrezor trezor
-  ++ stdenv.lib.optional enableQt4 pyqt4
+  ++ stdenv.lib.optional (enableQt4 || enableTrezor) pyqt4
   ++ stdenv.lib.optional enableTextUi python.modules.curses;
 
   preInstall = ''
