From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/47] Add namePrefix to emacs packages.
Date: Sat, 22 Jun 2013 00:04:53 +0000
Message-ID: <664.patch.017e8adca90e@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/017e8adca90e61013228ed70535f06f3d0586939
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will default to emacs${majorVersion}-${package}.

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../editors/emacs-modes/package-el/default.nix            | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index 255e2b806174..46046301e02d 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -1,8 +1,10 @@
 { stdenv, emacs }:
 
-args @ { name, src, deps ? [], ... }:
-
 with stdenv.lib;
+let
+  emacsMajorVersion = head (splitString "." emacs.version);
+in
+args @ { name, namePrefix ? "emacs"+emacsMajorVersion+"-", src, deps ? [], ... }:
 
 let
   packageElSupported = if (versionOlder emacs.version "24")
@@ -27,7 +29,7 @@ let
   '';
 in
 stdenv.mkDerivation ({
-  name = args.name;
+  name = namePrefix+args.name;
 
   # Run the emacs setup hook when this package is a build input
   propagatedBuildInputs = (args.propagatedBuildInputs or []) ++ deps ++ [ emacs ];
