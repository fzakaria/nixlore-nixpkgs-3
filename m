From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs24Packages.haskellMode updated to latest git.
Date: Wed, 17 Dec 2014 12:42:33 +0000
Message-ID: <5367.patch.7ebc62059e91@nixpkgs.nixlore.dev>
In-Reply-To: <5367@nixpkgs.nixlore.dev>
References: <5367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5367/commits/7ebc62059e910db8e03e91efed20ad4b141cbbe3
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/haskell/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/haskell/default.nix b/pkgs/applications/editors/emacs-modes/haskell/default.nix
index 3f4b93dc6381..dc818900a6dc 100644
--- a/pkgs/applications/editors/emacs-modes/haskell/default.nix
+++ b/pkgs/applications/editors/emacs-modes/haskell/default.nix
@@ -1,11 +1,11 @@
-{ stdenv, fetchurl, emacs, texinfo }:
+{ stdenv, fetchgit, emacs, texinfo }:
 
 stdenv.mkDerivation rec {
-  name = "haskell-mode-13.10";
+  name = "haskell-mode-20141113";
 
-  src = fetchurl {
-    url = "https://github.com/haskell/haskell-mode/archive/v13.10.tar.gz";
-    sha256 = "0hcg7wpalcdw8j36m8vd854zrrgym074r7m903rpwfrhx9mlg02b";
+  src = fetchgit {
+    url = "https://github.com/haskell/haskell-mode.git";
+    sha256 = "fc2a15f3a88f2343663e8b078464991a1af5ffe36c8158ee4f61c5d0358c9daf";
   };
 
   buildInputs = [ emacs texinfo ];
