From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs24Packages.haskellMode update to use fetchurl
Date: Thu, 18 Dec 2014 07:37:10 +0000
Message-ID: <5382.patch.e1c2ac404d61@nixpkgs.nixlore.dev>
In-Reply-To: <5382@nixpkgs.nixlore.dev>
References: <5382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5382/commits/e1c2ac404d61ab714fa052f87775fac7aa6e77f6
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/haskell/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/haskell/default.nix b/pkgs/applications/editors/emacs-modes/haskell/default.nix
index dc818900a6dc..cb96f590cb69 100644
--- a/pkgs/applications/editors/emacs-modes/haskell/default.nix
+++ b/pkgs/applications/editors/emacs-modes/haskell/default.nix
@@ -1,11 +1,11 @@
-{ stdenv, fetchgit, emacs, texinfo }:
+{ stdenv, fetchurl, emacs, texinfo }:
 
 stdenv.mkDerivation rec {
   name = "haskell-mode-20141113";
 
-  src = fetchgit {
-    url = "https://github.com/haskell/haskell-mode.git";
-    sha256 = "fc2a15f3a88f2343663e8b078464991a1af5ffe36c8158ee4f61c5d0358c9daf";
+  src = fetchurl {
+    url = "https://github.com/haskell/haskell-mode/archive/fa6468ed36166799439ffea454dddf85335bb424.zip";
+    sha256 = "0y5nz565dyvwjgm16w2jbknnkhnqn3v0lgp08axmnxd6rbkpm33d";
   };
 
   buildInputs = [ emacs texinfo ];
