From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] fava: Remove deps: livereload beancount-pygments-lexer
Date: Sat, 28 May 2016 16:36:35 +0000
Message-ID: <15785.patch.400e611f6251@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785/commits/400e611f62519c59abf51f02937b57d208066d4d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 7665d6fa824b..2d20b17990fc 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -63,10 +63,8 @@ python3Packages.buildPythonApplication rec {
   checkPhase = "py.test";
 
   propagatedBuildInputs = with python3Packages;
-    [ flask dateutil pygments livereload wheel markdown2 flaskbabel tornado
-      click
-      beancount-pygments-lexer ] ++
-    [ beancount ];
+    [ flask dateutil pygments wheel markdown2 flaskbabel tornado
+      click beancount ];
 
   meta = {
     homepage = https://github.com/aumayr/fava;
