From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] asdf: 3.1.6 -> 3.1.7
Date: Sat, 24 Sep 2016 00:37:01 +0000
Message-ID: <18907.patch.278b357be8eb@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/278b357be8eb9c5b30ae7ba3e4f5393c8b6eddcf
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/asdf/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lisp-modules/asdf/default.nix b/pkgs/development/lisp-modules/asdf/default.nix
index dbf429d8daf8..278690f3a1c8 100644
--- a/pkgs/development/lisp-modules/asdf/default.nix
+++ b/pkgs/development/lisp-modules/asdf/default.nix
@@ -3,11 +3,11 @@ let
   s = # Generated upstream information
   rec {
     baseName="asdf";
-    version="3.1.6";
+    version="3.1.7";
     name="${baseName}-${version}";
-    hash="0535pf1828w5q6ydhmawf5f33xh6bc2czw76llgpikla0gdzh58w";
-    url="http://common-lisp.net/project/asdf/archives/asdf-3.1.6.tar.gz";
-    sha256="0535pf1828w5q6ydhmawf5f33xh6bc2czw76llgpikla0gdzh58w";
+    hash="16x065q6adidbdr77axsxz4f8c818szfz0b9sw1a4c89y82ylsnn";
+    url="http://common-lisp.net/project/asdf/archives/asdf-3.1.7.tar.gz";
+    sha256="16x065q6adidbdr77axsxz4f8c818szfz0b9sw1a4c89y82ylsnn";
   };
   buildInputs = [
     texinfo texLive perl
@@ -19,6 +19,7 @@ stdenv.mkDerivation {
   src = fetchurl {
     inherit (s) url sha256;
   };
+  sourceRoot = ".";
   buildPhase = ''
     make build/asdf.lisp
     make -C doc asdf.info asdf.html
