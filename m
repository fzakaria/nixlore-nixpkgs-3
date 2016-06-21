From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] texlive: fixup some packages missing from scheme-full
Date: Tue, 21 Jun 2016 10:24:59 +0000
Message-ID: <16391.patch.c6376a3e9aa6@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391/commits/c6376a3e9aa6a3f2feaa6a4a4de797b652599956
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully they're all now.
---
 pkgs/tools/typesetting/tex/texlive/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 685f266adbee..30a60183cb36 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -46,6 +46,10 @@ let
         hasRunfiles = false; # only *.po for tlmgr
       };
 
+      xdvi = orig.xdvi // { # it seems to need it to transform fonts
+        deps = (orig.xdvi.deps or {}) // { inherit (tl) metafont; };
+      };
+
       # remove dependency-heavy packages from the basic collections
       collection-basic = orig.collection-basic // {
         deps = removeAttrs orig.collection-basic.deps [ "luatex" "metafont" "xdvi" ];
@@ -53,9 +57,15 @@ let
       latex = orig.latex // {
         deps = removeAttrs orig.latex.deps [ "luatex" ];
       };
-
-      xdvi = orig.xdvi // { # it seems to need it to transform fonts
-        deps = (orig.xdvi.deps or {}) // { inherit (tl) metafont; };
+      # add them elsewhere so that collections cover all packages
+      collection-luatex = orig.collection-luatex // {
+        deps = orig.collection-luatex.deps // { inherit (tl) luatex; };
+      };
+      collection-metapost = orig.collection-metapost // {
+        deps = orig.collection-metapost.deps // { inherit (tl) metafont; };
+      };
+      collection-genericextra = orig.collection-genericextra // {
+        deps = orig.collection-genericextra.deps // { inherit (tl) xdvi; };
       };
     }; # overrides
 
