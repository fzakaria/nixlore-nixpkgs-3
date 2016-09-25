From: "Alexandre Px" <al@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix @FRidh remarks
Date: Sun, 25 Sep 2016 19:30:36 +0000
Message-ID: <18958.patch.6a6de873a434@nixpkgs.nixlore.dev>
In-Reply-To: <18958@nixpkgs.nixlore.dev>
References: <18958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18958/commits/6a6de873a434f91bb32742f712ad4ea7c7651d6e
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4d123ee014b..5c30cfbfeb13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1407,7 +1407,7 @@ in modules // {
       maintainers = with maintainers; [ abbradar ];
     };
   };
-  
+
   awscli = buildPythonPackage rec {
     name = "awscli-${version}";
     version = "1.10.51";
@@ -6185,10 +6185,9 @@ in modules // {
   editorconfig = buildPythonPackage rec {
     name = "editorconfig";
 
-    src = pkgs.fetchgit {
-      url = "https://github.com/editorconfig/editorconfig-core-py.git";
-      rev = "582fbd04f9b31eb518afda56e2fc5378d24a07d6";
-      sha256 = "0gapdrnw6wc75vq867ki2vhsynqn82jb80knf1d704db99cgbnjb";
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/89/b9/29a4d312d958d298cedf0019b60168dc680f79d7ca394664dd82cf4f66a3/EditorConfig-0.12.0.tar.gz";
+      sha256 = "1ah5hnrjw8r3pq586rh1w1ykqpb2dwzhhjc04d0n95fza1a3k9zd";
     };
 
     meta = {
@@ -6197,7 +6196,7 @@ in modules // {
       license = stdenv.lib.licenses.psfl;
     };
   };
-  
+
   elasticsearchdsl = buildPythonPackage (rec {
     name = "elasticsearch-dsl-0.0.9";
 
@@ -7335,8 +7334,10 @@ in modules // {
   jsbeautifier = buildPythonApplication rec {
     name = "jsbeautifier-1.6.4";
 
+    propagatedBuildInputs = with self; [ six ];
+
     buildInputs = with self; [ editorconfig pytest six ];
-    
+
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/e4/76/dcc8f0d76253763fb6d7035be31cb7be5f185d2877faa96759be40ef5e55/${name}.tar.gz";
       sha256 = "074n8f4ncz5pf0jkkf6i6by30qnaj5208sszaf9p86kgdigcdaf8";
@@ -7348,7 +7349,7 @@ in modules // {
       license     = stdenv.lib.licenses.mit;
     };
   };
-  
+
   jsonpatch = buildPythonPackage rec {
     name = "jsonpatch-1.11";
 
