From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] electrum: TREZOR implicitly enable PyQt4
Date: Mon, 30 Mar 2015 22:18:56 +0000
Message-ID: <7094.patch.50b081de819f@nixpkgs.nixlore.dev>
In-Reply-To: <7094@nixpkgs.nixlore.dev>
References: <7094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7094/commits/50b081de819ff0cbff909d78ae74746a7fe4fca9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index c4796869131c..f580d8fb0a4e 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -27,7 +27,7 @@ pythonPackages.buildPythonPackage rec {
     tlslite
   ]
   ++ stdenv.lib.optional enableTrezor trezor
-  ++ stdenv.lib.optional enableQt4 pyqt4
+  ++ stdenv.lib.optional (enableQt4 || enableTrezor) pyqt4
   ++ stdenv.lib.optional enableTextUi python.modules.curses;
 
   preInstall = ''
