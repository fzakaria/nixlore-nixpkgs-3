From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Don't generate docs (this goes into the tlType="doc" and we don't install those by default)
Date: Thu, 28 Nov 2019 18:24:57 +0000
Message-ID: <74519.patch.21cea5a5f02b@nixpkgs.nixlore.dev>
In-Reply-To: <74519@nixpkgs.nixlore.dev>
References: <74519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74519/commits/21cea5a5f02be254a88e75e184858eb2fb632588
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/texlive.xml | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/doc/languages-frameworks/texlive.xml b/doc/languages-frameworks/texlive.xml
index 33da00e6a14a..e908133f4f2f 100644
--- a/doc/languages-frameworks/texlive.xml
+++ b/doc/languages-frameworks/texlive.xml
@@ -93,16 +93,14 @@ let
       runHook postUnpack
     '';
 
-    nativeBuildInputs = [ texlive.combined.scheme-medium ];
+    nativeBuildInputs = [ texlive.combined.scheme-small ];
 
     dontConfigure = true;
 
     buildPhase = ''
       runHook preBuild
 
-      # Generate documentation
-      latexmk -pdf foiltex.dtx
-      # Generate style files
+      # Generate the style files
       latex foiltex.ins
 
       runHook postBuild
@@ -113,7 +111,7 @@ let
 
       path="$out/tex/latex/foiltex"
       mkdir -p "$path"
-      cp *.{cls,def,clo,pdf} "$path/"
+      cp *.{cls,def,clo} "$path/"
 
       runHook postInstall
     '';
