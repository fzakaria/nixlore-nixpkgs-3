From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/81] Switch to docbook-index package
Date: Tue, 03 Sep 2019 17:42:06 +0000
Message-ID: <68020.patch.cfec95002ecd@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/cfec95002ecdac78e724ec85292cb39ca196dcb1
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile    | 2 +-
 doc/default.nix | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index a052435f4312..c6ea9cec75b2 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -43,7 +43,7 @@ out/html/index.html: doc-support/result manual-full.xml style.css highlightjs
 
 	cp doc-support/result/elasticlunr/elasticlunr.min.js out/html/
 	cp doc-support/result/search.js out/html/
-	/home/grahamc/projects/github.com/grahamc/docbook-index/target/debug/docbook-index \
+	docbook-index \
 		./manual-full.xml \
 		./out/html/ \
 		./out/html/index.json
diff --git a/doc/default.nix b/doc/default.nix
index d9051167dee5..1855e5401f1c 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -5,7 +5,8 @@ let
 in pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
 
-  buildInputs = with pkgs; [ pandoc libxml2 libxslt zip jing  xmlformat ];
+  buildInputs = with pkgs; [ pandoc libxml2 libxslt zip jing xmlformat
+    docbook-index ];
 
   src = ./.;
 
