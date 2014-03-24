From: "vi" <noreply@example.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Have Mnemosyne take pkgs, rather than pythonPackages as argument.
Date: Mon, 24 Mar 2014 18:56:44 +0000
Message-ID: <2022.patch.ed63dcb7c7f8@nixpkgs.nixlore.dev>
In-Reply-To: <2022@nixpkgs.nixlore.dev>
References: <2022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2022/commits/ed63dcb7c7f84d6bd67d980c0d731782bead7ee7
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mnemosyne/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
index f55a7efe9643..44f2d229fbe2 100644
--- a/pkgs/games/mnemosyne/default.nix
+++ b/pkgs/games/mnemosyne/default.nix
@@ -1,8 +1,8 @@
-{stdenv, fetchurl, pythonPackages}:
+{stdenv, fetchurl, pkgs}:
 let 
   version = "2.2.1";
-  inherit (pythonPackages) pyqt4 matplotlib cherrypy sqlite3;
-in pythonPackages.buildPythonPackage rec {
+  inherit (pkgs.pythonPackages) buildPythonPackage pyqt4 matplotlib cherrypy sqlite3;
+in buildPythonPackage rec {
   name = "mnemosyne-${version}";
   src = fetchurl {
     url    = "http://sourceforge.net/projects/mnemosyne-proj/files/mnemosyne/${name}/Mnemosyne-${version}.tar.gz";
