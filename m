From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Carnix 0.8.10 with correct crates.io
Date: Wed, 16 May 2018 11:46:04 +0000
Message-ID: <40587.patch.b91defb2930b@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587/commits/b91defb2930b6e843ed566b63468ca213cb8ceaf
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/crates-io.nix | 94 +++++++++++++--------------
 1 file changed, 47 insertions(+), 47 deletions(-)

diff --git a/pkgs/build-support/rust/crates-io.nix b/pkgs/build-support/rust/crates-io.nix
index 9b15222b8f04..6debf147e55b 100644
--- a/pkgs/build-support/rust/crates-io.nix
+++ b/pkgs/build-support/rust/crates-io.nix
@@ -312,62 +312,62 @@ rec {
   ];
 
 
-  crates.carnix."0.8.9" = deps: { features?(features_.carnix."0.8.9" deps {}) }: buildRustCrate {
+  crates.carnix."0.8.10" = deps: { features?(features_.carnix."0.8.10" deps {}) }: buildRustCrate {
     crateName = "carnix";
-    version = "0.8.9";
+    version = "0.8.10";
     authors = [ "pe@pijul.org <pe@pijul.org>" ];
-    sha256 = "1knd6znmwbc58h9g8fplmacc30jskbdn1sdyvilh5l5bxfws78cy";
+    sha256 = "1mn1gzrbv01wn2vgjghah1hzbh6ancx14brb53calj3lrvgb7885";
     crateBin =
       [{  name = "cargo-generate-nixfile";  path = "src/cargo-generate-nixfile.rs"; }] ++
       [{  name = "carnix";  path = "src/main.rs"; }];
     dependencies = mapFeatures features ([
-      (crates."clap"."${deps."carnix"."0.8.9"."clap"}" deps)
-      (crates."dirs"."${deps."carnix"."0.8.9"."dirs"}" deps)
-      (crates."env_logger"."${deps."carnix"."0.8.9"."env_logger"}" deps)
-      (crates."error_chain"."${deps."carnix"."0.8.9"."error_chain"}" deps)
-      (crates."itertools"."${deps."carnix"."0.8.9"."itertools"}" deps)
-      (crates."log"."${deps."carnix"."0.8.9"."log"}" deps)
-      (crates."nom"."${deps."carnix"."0.8.9"."nom"}" deps)
-      (crates."regex"."${deps."carnix"."0.8.9"."regex"}" deps)
-      (crates."rusqlite"."${deps."carnix"."0.8.9"."rusqlite"}" deps)
-      (crates."serde"."${deps."carnix"."0.8.9"."serde"}" deps)
-      (crates."serde_derive"."${deps."carnix"."0.8.9"."serde_derive"}" deps)
-      (crates."serde_json"."${deps."carnix"."0.8.9"."serde_json"}" deps)
-      (crates."tempdir"."${deps."carnix"."0.8.9"."tempdir"}" deps)
-      (crates."toml"."${deps."carnix"."0.8.9"."toml"}" deps)
+      (crates."clap"."${deps."carnix"."0.8.10"."clap"}" deps)
+      (crates."dirs"."${deps."carnix"."0.8.10"."dirs"}" deps)
+      (crates."env_logger"."${deps."carnix"."0.8.10"."env_logger"}" deps)
+      (crates."error_chain"."${deps."carnix"."0.8.10"."error_chain"}" deps)
+      (crates."itertools"."${deps."carnix"."0.8.10"."itertools"}" deps)
+      (crates."log"."${deps."carnix"."0.8.10"."log"}" deps)
+      (crates."nom"."${deps."carnix"."0.8.10"."nom"}" deps)
+      (crates."regex"."${deps."carnix"."0.8.10"."regex"}" deps)
+      (crates."rusqlite"."${deps."carnix"."0.8.10"."rusqlite"}" deps)
+      (crates."serde"."${deps."carnix"."0.8.10"."serde"}" deps)
+      (crates."serde_derive"."${deps."carnix"."0.8.10"."serde_derive"}" deps)
+      (crates."serde_json"."${deps."carnix"."0.8.10"."serde_json"}" deps)
+      (crates."tempdir"."${deps."carnix"."0.8.10"."tempdir"}" deps)
+      (crates."toml"."${deps."carnix"."0.8.10"."toml"}" deps)
     ]);
   };
-  features_.carnix."0.8.9" = deps: f: updateFeatures f (rec {
-    carnix."0.8.9".default = (f.carnix."0.8.9".default or true);
-    clap."${deps.carnix."0.8.9".clap}".default = true;
-    dirs."${deps.carnix."0.8.9".dirs}".default = true;
-    env_logger."${deps.carnix."0.8.9".env_logger}".default = true;
-    error_chain."${deps.carnix."0.8.9".error_chain}".default = true;
-    itertools."${deps.carnix."0.8.9".itertools}".default = true;
-    log."${deps.carnix."0.8.9".log}".default = true;
-    nom."${deps.carnix."0.8.9".nom}".default = true;
-    regex."${deps.carnix."0.8.9".regex}".default = true;
-    rusqlite."${deps.carnix."0.8.9".rusqlite}".default = true;
-    serde."${deps.carnix."0.8.9".serde}".default = true;
-    serde_derive."${deps.carnix."0.8.9".serde_derive}".default = true;
-    serde_json."${deps.carnix."0.8.9".serde_json}".default = true;
-    tempdir."${deps.carnix."0.8.9".tempdir}".default = true;
-    toml."${deps.carnix."0.8.9".toml}".default = true;
+  features_.carnix."0.8.10" = deps: f: updateFeatures f (rec {
+    carnix."0.8.10".default = (f.carnix."0.8.10".default or true);
+    clap."${deps.carnix."0.8.10".clap}".default = true;
+    dirs."${deps.carnix."0.8.10".dirs}".default = true;
+    env_logger."${deps.carnix."0.8.10".env_logger}".default = true;
+    error_chain."${deps.carnix."0.8.10".error_chain}".default = true;
+    itertools."${deps.carnix."0.8.10".itertools}".default = true;
+    log."${deps.carnix."0.8.10".log}".default = true;
+    nom."${deps.carnix."0.8.10".nom}".default = true;
+    regex."${deps.carnix."0.8.10".regex}".default = true;
+    rusqlite."${deps.carnix."0.8.10".rusqlite}".default = true;
+    serde."${deps.carnix."0.8.10".serde}".default = true;
+    serde_derive."${deps.carnix."0.8.10".serde_derive}".default = true;
+    serde_json."${deps.carnix."0.8.10".serde_json}".default = true;
+    tempdir."${deps.carnix."0.8.10".tempdir}".default = true;
+    toml."${deps.carnix."0.8.10".toml}".default = true;
   }) [
-    (features_.clap."${deps."carnix"."0.8.9"."clap"}" deps)
-    (features_.dirs."${deps."carnix"."0.8.9"."dirs"}" deps)
-    (features_.env_logger."${deps."carnix"."0.8.9"."env_logger"}" deps)
-    (features_.error_chain."${deps."carnix"."0.8.9"."error_chain"}" deps)
-    (features_.itertools."${deps."carnix"."0.8.9"."itertools"}" deps)
-    (features_.log."${deps."carnix"."0.8.9"."log"}" deps)
-    (features_.nom."${deps."carnix"."0.8.9"."nom"}" deps)
-    (features_.regex."${deps."carnix"."0.8.9"."regex"}" deps)
-    (features_.rusqlite."${deps."carnix"."0.8.9"."rusqlite"}" deps)
-    (features_.serde."${deps."carnix"."0.8.9"."serde"}" deps)
-    (features_.serde_derive."${deps."carnix"."0.8.9"."serde_derive"}" deps)
-    (features_.serde_json."${deps."carnix"."0.8.9"."serde_json"}" deps)
-    (features_.tempdir."${deps."carnix"."0.8.9"."tempdir"}" deps)
-    (features_.toml."${deps."carnix"."0.8.9"."toml"}" deps)
+    (features_.clap."${deps."carnix"."0.8.10"."clap"}" deps)
+    (features_.dirs."${deps."carnix"."0.8.10"."dirs"}" deps)
+    (features_.env_logger."${deps."carnix"."0.8.10"."env_logger"}" deps)
+    (features_.error_chain."${deps."carnix"."0.8.10"."error_chain"}" deps)
+    (features_.itertools."${deps."carnix"."0.8.10"."itertools"}" deps)
+    (features_.log."${deps."carnix"."0.8.10"."log"}" deps)
+    (features_.nom."${deps."carnix"."0.8.10"."nom"}" deps)
+    (features_.regex."${deps."carnix"."0.8.10"."regex"}" deps)
+    (features_.rusqlite."${deps."carnix"."0.8.10"."rusqlite"}" deps)
+    (features_.serde."${deps."carnix"."0.8.10"."serde"}" deps)
+    (features_.serde_derive."${deps."carnix"."0.8.10"."serde_derive"}" deps)
+    (features_.serde_json."${deps."carnix"."0.8.10"."serde_json"}" deps)
+    (features_.tempdir."${deps."carnix"."0.8.10"."tempdir"}" deps)
+    (features_.toml."${deps."carnix"."0.8.10"."toml"}" deps)
   ];
 
 
