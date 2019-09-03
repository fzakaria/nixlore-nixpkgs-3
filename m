From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/81] docbook-index: 0.1.3 -> 0.1.4
Date: Tue, 03 Sep 2019 17:42:40 +0000
Message-ID: <68020.patch.21a87aec0249@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/21a87aec0249d95fb28f3be856d9140da325188b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/docbook-index/Cargo.nix     |  4 +--
 pkgs/tools/misc/docbook-index/crates-io.nix | 30 ++++++++++-----------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/misc/docbook-index/Cargo.nix b/pkgs/tools/misc/docbook-index/Cargo.nix
index 00c89abf7322..afc4b0bea948 100644
--- a/pkgs/tools/misc/docbook-index/Cargo.nix
+++ b/pkgs/tools/misc/docbook-index/Cargo.nix
@@ -6,12 +6,12 @@ let inherit (lib.lists) fold;
 in
 rec {
   crates = cratesIO;
-  docbook_index = crates.crates.docbook_index."0.1.3" deps;
+  docbook_index = crates.crates.docbook_index."0.1.4" deps;
   __all = [ (docbook_index {}) ];
   deps.aho_corasick."0.7.4" = {
     memchr = "2.2.0";
   };
-  deps.docbook_index."0.1.3" = {
+  deps.docbook_index."0.1.4" = {
     elasticlunr_rs = "2.3.5";
     glob = "0.3.0";
     xml_rs = "0.8.0";
diff --git a/pkgs/tools/misc/docbook-index/crates-io.nix b/pkgs/tools/misc/docbook-index/crates-io.nix
index c8363cb08c92..784c72bfc776 100644
--- a/pkgs/tools/misc/docbook-index/crates-io.nix
+++ b/pkgs/tools/misc/docbook-index/crates-io.nix
@@ -39,29 +39,29 @@ rec {
 
 
 # end
-# docbook-index-0.1.3
+# docbook-index-0.1.4
 
-  crates.docbook_index."0.1.3" = deps: { features?(features_.docbook_index."0.1.3" deps {}) }: buildRustCrate {
+  crates.docbook_index."0.1.4" = deps: { features?(features_.docbook_index."0.1.4" deps {}) }: buildRustCrate {
     crateName = "docbook-index";
-    version = "0.1.3";
+    version = "0.1.4";
     authors = [ "Graham Christensen <graham@grahamc.com>" ];
     edition = "2018";
-    sha256 = "0smn9jcpyhnl35cxg0pc0i7y95bkrd396h0rz1zdjm1gcbghp0ss";
+    sha256 = "08brd0fyrasambp0aqrkl4i1lm2qj3ry822r960hkxk7vd5d5xji";
     dependencies = mapFeatures features ([
-      (crates."elasticlunr_rs"."${deps."docbook_index"."0.1.3"."elasticlunr_rs"}" deps)
-      (crates."glob"."${deps."docbook_index"."0.1.3"."glob"}" deps)
-      (crates."xml_rs"."${deps."docbook_index"."0.1.3"."xml_rs"}" deps)
+      (crates."elasticlunr_rs"."${deps."docbook_index"."0.1.4"."elasticlunr_rs"}" deps)
+      (crates."glob"."${deps."docbook_index"."0.1.4"."glob"}" deps)
+      (crates."xml_rs"."${deps."docbook_index"."0.1.4"."xml_rs"}" deps)
     ]);
   };
-  features_.docbook_index."0.1.3" = deps: f: updateFeatures f (rec {
-    docbook_index."0.1.3".default = (f.docbook_index."0.1.3".default or true);
-    elasticlunr_rs."${deps.docbook_index."0.1.3".elasticlunr_rs}".default = true;
-    glob."${deps.docbook_index."0.1.3".glob}".default = true;
-    xml_rs."${deps.docbook_index."0.1.3".xml_rs}".default = true;
+  features_.docbook_index."0.1.4" = deps: f: updateFeatures f (rec {
+    docbook_index."0.1.4".default = (f.docbook_index."0.1.4".default or true);
+    elasticlunr_rs."${deps.docbook_index."0.1.4".elasticlunr_rs}".default = true;
+    glob."${deps.docbook_index."0.1.4".glob}".default = true;
+    xml_rs."${deps.docbook_index."0.1.4".xml_rs}".default = true;
   }) [
-    (features_.elasticlunr_rs."${deps."docbook_index"."0.1.3"."elasticlunr_rs"}" deps)
-    (features_.glob."${deps."docbook_index"."0.1.3"."glob"}" deps)
-    (features_.xml_rs."${deps."docbook_index"."0.1.3"."xml_rs"}" deps)
+    (features_.elasticlunr_rs."${deps."docbook_index"."0.1.4"."elasticlunr_rs"}" deps)
+    (features_.glob."${deps."docbook_index"."0.1.4"."glob"}" deps)
+    (features_.xml_rs."${deps."docbook_index"."0.1.4"."xml_rs"}" deps)
   ];
 
 
