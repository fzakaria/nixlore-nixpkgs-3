From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/81] docbook-index: 0.1.2 -> 0.1.3
Date: Tue, 03 Sep 2019 17:42:15 +0000
Message-ID: <68020.patch.7f20974a3a74@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/7f20974a3a74192874a5e9a6f70af2d0519189b3
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/docbook-index/Cargo.nix     |  4 +--
 pkgs/tools/misc/docbook-index/crates-io.nix | 30 ++++++++++-----------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/misc/docbook-index/Cargo.nix b/pkgs/tools/misc/docbook-index/Cargo.nix
index 2b2c18811afa..00c89abf7322 100644
--- a/pkgs/tools/misc/docbook-index/Cargo.nix
+++ b/pkgs/tools/misc/docbook-index/Cargo.nix
@@ -6,12 +6,12 @@ let inherit (lib.lists) fold;
 in
 rec {
   crates = cratesIO;
-  docbook_index = crates.crates.docbook_index."0.1.2" deps;
+  docbook_index = crates.crates.docbook_index."0.1.3" deps;
   __all = [ (docbook_index {}) ];
   deps.aho_corasick."0.7.4" = {
     memchr = "2.2.0";
   };
-  deps.docbook_index."0.1.2" = {
+  deps.docbook_index."0.1.3" = {
     elasticlunr_rs = "2.3.5";
     glob = "0.3.0";
     xml_rs = "0.8.0";
diff --git a/pkgs/tools/misc/docbook-index/crates-io.nix b/pkgs/tools/misc/docbook-index/crates-io.nix
index abd49d4716e0..c8363cb08c92 100644
--- a/pkgs/tools/misc/docbook-index/crates-io.nix
+++ b/pkgs/tools/misc/docbook-index/crates-io.nix
@@ -39,29 +39,29 @@ rec {
 
 
 # end
-# docbook-index-0.1.2
+# docbook-index-0.1.3
 
-  crates.docbook_index."0.1.2" = deps: { features?(features_.docbook_index."0.1.2" deps {}) }: buildRustCrate {
+  crates.docbook_index."0.1.3" = deps: { features?(features_.docbook_index."0.1.3" deps {}) }: buildRustCrate {
     crateName = "docbook-index";
-    version = "0.1.2";
+    version = "0.1.3";
     authors = [ "Graham Christensen <graham@grahamc.com>" ];
     edition = "2018";
-    sha256 = "1iy8gjavq589rc2ccgavzjhvib7d8xkwm95rbii4jgf7ll1c23r3";
+    sha256 = "0smn9jcpyhnl35cxg0pc0i7y95bkrd396h0rz1zdjm1gcbghp0ss";
     dependencies = mapFeatures features ([
-      (crates."elasticlunr_rs"."${deps."docbook_index"."0.1.2"."elasticlunr_rs"}" deps)
-      (crates."glob"."${deps."docbook_index"."0.1.2"."glob"}" deps)
-      (crates."xml_rs"."${deps."docbook_index"."0.1.2"."xml_rs"}" deps)
+      (crates."elasticlunr_rs"."${deps."docbook_index"."0.1.3"."elasticlunr_rs"}" deps)
+      (crates."glob"."${deps."docbook_index"."0.1.3"."glob"}" deps)
+      (crates."xml_rs"."${deps."docbook_index"."0.1.3"."xml_rs"}" deps)
     ]);
   };
-  features_.docbook_index."0.1.2" = deps: f: updateFeatures f (rec {
-    docbook_index."0.1.2".default = (f.docbook_index."0.1.2".default or true);
-    elasticlunr_rs."${deps.docbook_index."0.1.2".elasticlunr_rs}".default = true;
-    glob."${deps.docbook_index."0.1.2".glob}".default = true;
-    xml_rs."${deps.docbook_index."0.1.2".xml_rs}".default = true;
+  features_.docbook_index."0.1.3" = deps: f: updateFeatures f (rec {
+    docbook_index."0.1.3".default = (f.docbook_index."0.1.3".default or true);
+    elasticlunr_rs."${deps.docbook_index."0.1.3".elasticlunr_rs}".default = true;
+    glob."${deps.docbook_index."0.1.3".glob}".default = true;
+    xml_rs."${deps.docbook_index."0.1.3".xml_rs}".default = true;
   }) [
-    (features_.elasticlunr_rs."${deps."docbook_index"."0.1.2"."elasticlunr_rs"}" deps)
-    (features_.glob."${deps."docbook_index"."0.1.2"."glob"}" deps)
-    (features_.xml_rs."${deps."docbook_index"."0.1.2"."xml_rs"}" deps)
+    (features_.elasticlunr_rs."${deps."docbook_index"."0.1.3"."elasticlunr_rs"}" deps)
+    (features_.glob."${deps."docbook_index"."0.1.3"."glob"}" deps)
+    (features_.xml_rs."${deps."docbook_index"."0.1.3"."xml_rs"}" deps)
   ];
 
 
