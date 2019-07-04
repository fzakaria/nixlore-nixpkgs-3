From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] docs: find docbook rng from doc-support
Date: Thu, 04 Jul 2019 13:17:25 +0000
Message-ID: <64301.patch.e65c2c66726d@nixpkgs.nixlore.dev>
In-Reply-To: <64301@nixpkgs.nixlore.dev>
References: <64301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64301/commits/e65c2c66726dfa77e3b9ab51ae85887884162c8f
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                | 4 ++--
 doc/default.nix             | 1 -
 doc/doc-support/default.nix | 3 +++
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index 06a70519488e..afd3c781ebf9 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -25,8 +25,8 @@ clean:
 	rm -rf ./out/ ./highlightjs
 
 .PHONY: validate
-validate: manual-full.xml
-	jing "$$RNG" manual-full.xml
+validate: manual-full.xml doc-support/result
+	jing doc-support/result/docbook.rng manual-full.xml
 
 out/html/index.html: manual-full.xml style.css highlightjs
 	mkdir -p out/html
diff --git a/doc/default.nix b/doc/default.nix
index 5cd91e0f1121..5a606981d8c2 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -15,7 +15,6 @@ in pkgs.stdenv.mkDerivation {
   # otherwise they won't reapply :)
   HIGHLIGHTJS = pkgs.documentation-highlighter;
   XSL = "${pkgs.docbook_xsl_ns}/xml/xsl";
-  RNG = "${pkgs.docbook5}/xml/rng/docbook/docbook.rng";
   XMLFORMAT_CONFIG = ../nixos/doc/xmlformat.conf;
   xsltFlags = lib.concatStringsSep " " [
     "--param section.autolabel 1"
diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index 94b3ea464d9f..6cf7666ccf8d 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -10,6 +10,9 @@ in pkgs.runCommand "doc-support" {}
     cd result
     ln -s ${locationsXml} ./function-locations.xml
     ln -s ${functionDocs} ./function-docs
+
+    ln -s ${pkgs.docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
+
     echo -n "${version}" > ./version
   )
   mv result $out
