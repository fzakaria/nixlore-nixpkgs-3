From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] anki: fix package name
Date: Wed, 15 Nov 2017 20:47:34 +0000
Message-ID: <31713.patch.a2bebdd6cedb@nixpkgs.nixlore.dev>
In-Reply-To: <31713@nixpkgs.nixlore.dev>
References: <31713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31713/commits/a2bebdd6cedb58819cc1738282b9f02964d34a9a
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index b898fa1bbc57..0208739706d7 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -1,5 +1,5 @@
 { stdenv
-, buildPythonPackage
+, buildPythonApplication
 , callPackage
 , lib
 , python
@@ -27,7 +27,7 @@ let
 
     qt4 = pyqt4.qt;
 
-in buildPythonPackage rec {
+in buildPythonApplication rec {
     version = "2.0.47";
     name = "anki-${version}";
 
