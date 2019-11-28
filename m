From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] split long line
Date: Thu, 28 Nov 2019 18:24:58 +0000
Message-ID: <74519.patch.fcc32589b363@nixpkgs.nixlore.dev>
In-Reply-To: <74519@nixpkgs.nixlore.dev>
References: <74519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74519/commits/fcc32589b3632a96ecd15f373f84f8d708a2be9c
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/texlive.xml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/texlive.xml b/doc/languages-frameworks/texlive.xml
index e908133f4f2f..8fa8f963b2f6 100644
--- a/doc/languages-frameworks/texlive.xml
+++ b/doc/languages-frameworks/texlive.xml
@@ -125,7 +125,10 @@ let
   };
   foiltex = { pkgs = [ foiltex_run ]; };
 
-  latex_with_foiltex = texlive.combine { inherit (texlive) scheme-small; inherit foiltex; };
+  latex_with_foiltex = texlive.combine {
+    inherit (texlive) scheme-small;
+    inherit foiltex;
+  };
 in
   runCommand "test.pdf" {
     nativeBuildInputs = [ latex_with_foiltex ];
