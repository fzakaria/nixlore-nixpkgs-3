From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ronn: update gems (mustache 1.1.1 -> 1.1.3)
Date: Tue, 15 Dec 2026 15:56:15 +0000
Message-ID: <602826.patch.53fa0affad39@nixpkgs.nixlore.dev>
In-Reply-To: <602826@nixpkgs.nixlore.dev>
References: <602826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602826/commits/53fa0affad39057a2b9bbd042d3a12a22423544a
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/ro/ronn/Gemfile.lock | 16 ++++++++--------
 pkgs/by-name/ro/ronn/gemset.nix   | 24 ++++++++++++------------
 pkgs/by-name/ro/ronn/package.nix  | 17 +++++++++++++++++
 3 files changed, 37 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ro/ronn/Gemfile.lock b/pkgs/by-name/ro/ronn/Gemfile.lock
index c0366bb17338..a50ea66b072d 100644
--- a/pkgs/by-name/ro/ronn/Gemfile.lock
+++ b/pkgs/by-name/ro/ronn/Gemfile.lock
@@ -1,17 +1,17 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    kramdown (2.4.0)
-      rexml
+    kramdown (2.6.1)
+      rexml (>= 3.4.4)
     kramdown-parser-gfm (1.1.0)
       kramdown (~> 2.0)
-    mini_portile2 (2.8.5)
-    mustache (1.1.1)
-    nokogiri (1.16.0)
+    mini_portile2 (2.8.9)
+    mustache (1.1.3)
+    nokogiri (1.19.7)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
-    racc (1.7.3)
-    rexml (3.2.6)
+    racc (1.8.1)
+    rexml (3.4.8)
     ronn-ng (0.10.1)
       kramdown (~> 2, >= 2.1)
       kramdown-parser-gfm (~> 1, >= 1.0.1)
@@ -25,4 +25,4 @@ DEPENDENCIES
   ronn-ng
 
 BUNDLED WITH
-   2.5.3
+   2.7.2
diff --git a/pkgs/by-name/ro/ronn/gemset.nix b/pkgs/by-name/ro/ronn/gemset.nix
index eb829046e9bc..7a6563275d2c 100644
--- a/pkgs/by-name/ro/ronn/gemset.nix
+++ b/pkgs/by-name/ro/ronn/gemset.nix
@@ -5,10 +5,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ic14hdcqxn821dvzki99zhmcy130yhv5fqfffkcf87asv5mnbmn";
+      sha256 = "0h962hnykygkqfj0bmf1wa8kmk6n81xfgp8qn6n5m1wwnrwk9vzv";
       type = "gem";
     };
-    version = "2.4.0";
+    version = "2.6.1";
   };
   kramdown-parser-gfm = {
     dependencies = [ "kramdown" ];
@@ -26,20 +26,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kl9c3kdchjabrihdqfmcplk3lq4cw1rr9f378y6q22qwy5dndvs";
+      sha256 = "12f2830x7pq3kj0v8nz0zjvaw02sv01bqs1zwdrc04704kwcgmqc";
       type = "gem";
     };
-    version = "2.8.5";
+    version = "2.8.9";
   };
   mustache = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1l0p4wx15mi3wnamfv92ipkia4nsx8qi132c6g51jfdma3fiz2ch";
+      sha256 = "1hlks2kkf3drbjb811cxyfp8f84rn9kjh9icms7idbz42ymgxgbm";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "1.1.3";
   };
   nokogiri = {
     dependencies = [
@@ -50,30 +50,30 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1l8b0i24h4irivyhwy9xmkjbggw86cxkzkiqdqg0jpcp9qc8h4rl";
+      sha256 = "1f4jz6yhzj7i8gl2zif4pld2plxalkf6pcbp4y3qzcacql3lbsdb";
       type = "gem";
     };
-    version = "1.16.0";
+    version = "1.19.7";
   };
   racc = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01b9662zd2x9bp4rdjfid07h09zxj7kvn7f5fghbqhzc625ap1dp";
+      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
       type = "gem";
     };
-    version = "1.7.3";
+    version = "1.8.1";
   };
   rexml = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05i8518ay14kjbma550mv0jm8a6di8yp5phzrd8rj44z9qnrlrp0";
+      sha256 = "1vnm59i71nkf1gji0yrnw5f44ky0vw59qf4dr27bdlh391b3b85y";
       type = "gem";
     };
-    version = "3.2.6";
+    version = "3.4.8";
   };
   ronn-ng = {
     dependencies = [
diff --git a/pkgs/by-name/ro/ronn/package.nix b/pkgs/by-name/ro/ronn/package.nix
index 86c1660e8bb7..154d45cc32e1 100644
--- a/pkgs/by-name/ro/ronn/package.nix
+++ b/pkgs/by-name/ro/ronn/package.nix
@@ -3,6 +3,8 @@
   lib,
   bundlerEnv,
   bundlerUpdateScript,
+  defaultGemConfig,
+  fetchpatch2,
   makeWrapper,
   groff,
   callPackage,
@@ -11,6 +13,21 @@ let
   rubyEnv = bundlerEnv {
     name = "ronn-gems";
     gemdir = ./.;
+    gemConfig = defaultGemConfig // {
+      ronn-ng = attrs: {
+        dontBuild = false;
+        patches = lib.optionals (lib.versionOlder attrs.version "0.10.2") [
+          # ronn-ng expects Mustache.template_path to be a String, but mustache >= 1.1.3
+          # returns an Array.
+          # Remove once a ronn-ng release includes https://github.com/apjanke/ronn-ng/pull/138.
+          (fetchpatch2 {
+            url = "https://github.com/apjanke/ronn-ng/commit/cd5500ae549be0c5a76cfe9f027047eec15eb955.patch?full_index=1";
+            includes = [ "lib/ronn/template.rb" ];
+            hash = "sha256-Yc0LGtJLCNwujbuS12gQh15Zruwub2FSUAPiib/GWC8=";
+          })
+        ];
+      };
+    };
   };
 in
 stdenv.mkDerivation {
