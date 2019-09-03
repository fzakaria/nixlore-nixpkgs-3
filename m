From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/81] docbook-index: 0.1.0 -> 0.1.1
Date: Tue, 03 Sep 2019 17:42:09 +0000
Message-ID: <68020.patch.1cf748f6c1c6@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/1cf748f6c1c6246a8f2f7de607e3b544b0662830
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/docbook-index/Cargo.nix     |  4 +--
 pkgs/tools/misc/docbook-index/crates-io.nix | 30 ++++++++++-----------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/misc/docbook-index/Cargo.nix b/pkgs/tools/misc/docbook-index/Cargo.nix
index 94e97d8d157b..bdc2d216bbd0 100644
--- a/pkgs/tools/misc/docbook-index/Cargo.nix
+++ b/pkgs/tools/misc/docbook-index/Cargo.nix
@@ -6,12 +6,12 @@ let inherit (lib.lists) fold;
 in
 rec {
   crates = cratesIO;
-  docbook_index = crates.crates.docbook_index."0.1.0" deps;
+  docbook_index = crates.crates.docbook_index."0.1.1" deps;
   __all = [ (docbook_index {}) ];
   deps.aho_corasick."0.7.4" = {
     memchr = "2.2.0";
   };
-  deps.docbook_index."0.1.0" = {
+  deps.docbook_index."0.1.1" = {
     elasticlunr_rs = "2.3.5";
     glob = "0.3.0";
     xml_rs = "0.8.0";
diff --git a/pkgs/tools/misc/docbook-index/crates-io.nix b/pkgs/tools/misc/docbook-index/crates-io.nix
index 31e316c328d2..222ccbd68555 100644
--- a/pkgs/tools/misc/docbook-index/crates-io.nix
+++ b/pkgs/tools/misc/docbook-index/crates-io.nix
@@ -39,29 +39,29 @@ rec {
 
 
 # end
-# docbook-index-0.1.0
+# docbook-index-0.1.1
 
-  crates.docbook_index."0.1.0" = deps: { features?(features_.docbook_index."0.1.0" deps {}) }: buildRustCrate {
+  crates.docbook_index."0.1.1" = deps: { features?(features_.docbook_index."0.1.1" deps {}) }: buildRustCrate {
     crateName = "docbook-index";
-    version = "0.1.0";
+    version = "0.1.1";
     authors = [ "Graham Christensen <graham@grahamc.com>" ];
     edition = "2018";
-    sha256 = "0d50mjqz3ywz0wss1d0wczyc7bg803w2jkgfsb1238i0xpry3yg6";
+    sha256 = "0y5bd6ygzqmcc0qw6qhki9mcnzlzcqz59dss98ibspqc6nk6l9p7";
     dependencies = mapFeatures features ([
-      (crates."elasticlunr_rs"."${deps."docbook_index"."0.1.0"."elasticlunr_rs"}" deps)
-      (crates."glob"."${deps."docbook_index"."0.1.0"."glob"}" deps)
-      (crates."xml_rs"."${deps."docbook_index"."0.1.0"."xml_rs"}" deps)
+      (crates."elasticlunr_rs"."${deps."docbook_index"."0.1.1"."elasticlunr_rs"}" deps)
+      (crates."glob"."${deps."docbook_index"."0.1.1"."glob"}" deps)
+      (crates."xml_rs"."${deps."docbook_index"."0.1.1"."xml_rs"}" deps)
     ]);
   };
-  features_.docbook_index."0.1.0" = deps: f: updateFeatures f (rec {
-    docbook_index."0.1.0".default = (f.docbook_index."0.1.0".default or true);
-    elasticlunr_rs."${deps.docbook_index."0.1.0".elasticlunr_rs}".default = true;
-    glob."${deps.docbook_index."0.1.0".glob}".default = true;
-    xml_rs."${deps.docbook_index."0.1.0".xml_rs}".default = true;
+  features_.docbook_index."0.1.1" = deps: f: updateFeatures f (rec {
+    docbook_index."0.1.1".default = (f.docbook_index."0.1.1".default or true);
+    elasticlunr_rs."${deps.docbook_index."0.1.1".elasticlunr_rs}".default = true;
+    glob."${deps.docbook_index."0.1.1".glob}".default = true;
+    xml_rs."${deps.docbook_index."0.1.1".xml_rs}".default = true;
   }) [
-    (features_.elasticlunr_rs."${deps."docbook_index"."0.1.0"."elasticlunr_rs"}" deps)
-    (features_.glob."${deps."docbook_index"."0.1.0"."glob"}" deps)
-    (features_.xml_rs."${deps."docbook_index"."0.1.0"."xml_rs"}" deps)
+    (features_.elasticlunr_rs."${deps."docbook_index"."0.1.1"."elasticlunr_rs"}" deps)
+    (features_.glob."${deps."docbook_index"."0.1.1"."glob"}" deps)
+    (features_.xml_rs."${deps."docbook_index"."0.1.1"."xml_rs"}" deps)
   ];
 
 
