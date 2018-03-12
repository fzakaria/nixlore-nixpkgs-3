From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] tests: add a generated test matrix for PDF generation/view
Date: Mon, 12 Mar 2018 02:06:16 +0000
Message-ID: <36842.patch.ab3a4076583e@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842/commits/ab3a4076583ea67055daf62fc2c2ee5516b2344c
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/composer.nix | 8 ++++++--
 tests/default.nix  | 1 +
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/tests/composer.nix b/tests/composer.nix
index a6aacd282cd2..1eda4ad4feeb 100644
--- a/tests/composer.nix
+++ b/tests/composer.nix
@@ -2,7 +2,7 @@
 let
   callPackage = pkgs.callPackage;
 in
-rec {
+pkgs.lib.makeExtensible (self: with self; {
   maxima = callPackage ./maxima.nix {};
   libreoffice = callPackage ./libreoffice.nix {
     
@@ -27,5 +27,9 @@ rec {
     pdfTest = imagemagick-pdf;
   };
 
+  view-pdf = pkgs.lib.genAttrs ["pdflatex" "xelatex" "imagemagick-pdf"]
+    (generator: pkgs.lib.genAttrs ["zathura" "evince"]
+       (viewer: self.${viewer}.override { pdfTest = self.${generator}; }));
+
   youtube-dl = callPackage ./youtube-dl/default.nix {};
-}
+})
diff --git a/tests/default.nix b/tests/default.nix
index 264599de8fde..51697ebe95f5 100644
--- a/tests/default.nix
+++ b/tests/default.nix
@@ -10,5 +10,6 @@ with import ./composer.nix { inherit pkgs; };
     zathura
     evince
     youtube-dl
+    view-pdf
     ;
 }
