From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fira-code-symbols: 20160811 -> 20191205
Date: Thu, 05 Dec 2019 07:35:26 +0000
Message-ID: <75034.patch.a94ef08dfdf1@nixpkgs.nixlore.dev>
In-Reply-To: <75034@nixpkgs.nixlore.dev>
References: <75034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75034/commits/a94ef08dfdf1231878c868ea721f3626f9bf65c9
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clean generate script, remove unused variable.
---
 pkgs/data/fonts/fira-code/fira_code_patch.py | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/data/fonts/fira-code/fira_code_patch.py b/pkgs/data/fonts/fira-code/fira_code_patch.py
index ee4531b6bcea..2f760cc2bcdf 100644
--- a/pkgs/data/fonts/fira-code/fira_code_patch.py
+++ b/pkgs/data/fonts/fira-code/fira_code_patch.py
@@ -8,14 +8,6 @@ from itertools import chain
 
 import fontforge
 
-ADDITIONAL_LIGATURES = [
-    'x.multiply',
-    'colon.uc',
-    'plus.lc',
-    'plus.tosf2',
-]
-
-
 def run(fontpath, outpath, starting_point=0xe100):
     try:
         font = fontforge.open(fontpath)
