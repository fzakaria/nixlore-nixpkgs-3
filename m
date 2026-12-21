From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/54] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 21 Dec 2026 11:44:58 +0000
Message-ID: <605465.patch.553fc0b971f4@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/553fc0b971f4dd9c066e000c7f0cb9a813eefe11
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 358 +++++++++---------
 .../vim/plugins/nvim-treesitter/overrides.nix |   8 +-
 2 files changed, 194 insertions(+), 172 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 2061e1bef5ea..49534f074803 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -213,23 +213,23 @@
     };
     bp = buildGrammar {
       language = "bp";
-      version = "0.0.0+rev=7fcdf70";
+      version = "0.0.0+rev=v0.8.0";
       src = fetchFromGitHub {
         owner = "ambroisie";
         repo = "tree-sitter-bp";
-        rev = "7fcdf705e70651ac4e767a88a6977f639ecad73a";
+        tag = "v0.8.0";
         hash = "sha256-CGpYsbVkoG0MO9SPWn9Bf1okrpKZ1z1/wSqIzlAeKVI=";
       };
       meta.homepage = "https://github.com/ambroisie/tree-sitter-bp";
     };
     bpftrace = buildGrammar {
       language = "bpftrace";
-      version = "0.0.0+rev=fbfd261";
+      version = "0.0.0+rev=v0.6.2";
       src = fetchFromGitHub {
         owner = "sgruszka";
         repo = "tree-sitter-bpftrace";
-        rev = "fbfd2612d3a8f56973672d978fe9facd7c33dbb4";
-        hash = "sha256-B0Zc/ALNFTdtcghxaQ1NgAzXObZihEyYUE1/ZFKaGM4=";
+        tag = "v0.6.2";
+        hash = "sha256-Hyb8/+GPK8XwSzz6KN3hzHuF89pikArVkWdVg6thP2k=";
       };
       meta.homepage = "https://github.com/sgruszka/tree-sitter-bpftrace";
     };
@@ -257,34 +257,34 @@
     };
     c3 = buildGrammar {
       language = "c3";
-      version = "0.0.0+rev=a279a2f";
+      version = "0.0.0+rev=v13.0.1";
       src = fetchFromGitHub {
         owner = "c3lang";
         repo = "tree-sitter-c3";
-        rev = "a279a2fe3c3ed07b40ded315cf72de8a76236dae";
+        tag = "v13.0.1";
         hash = "sha256-co4N9WsPwWBep0xcbqKC7KDCSP/xy9FZE+zze60t42Y=";
       };
       meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
     };
     c_sharp = buildGrammar {
       language = "c_sharp";
-      version = "0.0.0+rev=v0.24.0";
+      version = "0.0.0+rev=v0.25.0";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-c-sharp";
-        tag = "v0.24.0";
-        hash = "sha256-O1gIlpFNJOao/JsKgYkXxwkxLro0y5pPFIlEZhxfQyg=";
+        tag = "v0.25.0";
+        hash = "sha256-9uLuI5EwUSyMRPqpyGUkqSIS5OkNZLXYQ3+6v3W+5/s=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-c-sharp";
     };
     caddy = buildGrammar {
       language = "caddy";
-      version = "0.0.0+rev=2686186";
+      version = "0.0.0+rev=2b0dd90";
       src = fetchFromGitHub {
         owner = "opa-oz";
         repo = "tree-sitter-caddy";
-        rev = "2686186edb61be47960431c93a204fb249681360";
-        hash = "sha256-pKKx2qCqP/8JLhNebTogM24qzxh6bdX5i4mqGzTJKkw=";
+        rev = "2b0dd9066900568a3d6b33dc51d2e271cb48bd92";
+        hash = "sha256-lBHoxClycN0IYZR9R55Bp2u8WLAtiC9TLl/GEc+fT6s=";
       };
       meta.homepage = "https://github.com/opa-oz/tree-sitter-caddy";
     };
@@ -336,20 +336,20 @@
       language = "clojure";
       version = "0.0.0+rev=56a4c9d";
       src = fetchFromGitHub {
-        owner = "sogaiu";
+        owner = "clj-commons";
         repo = "tree-sitter-clojure";
         rev = "56a4c9de7940d18bad086cce0815544e0ac2b7f6";
         hash = "sha256-dGIGPuhrpsYFIXhWhwiMSJKx2Gtk1WLfyuQ0DefIeXI=";
       };
-      meta.homepage = "https://github.com/sogaiu/tree-sitter-clojure";
+      meta.homepage = "https://github.com/clj-commons/tree-sitter-clojure";
     };
     cmake = buildGrammar {
       language = "cmake";
-      version = "0.0.0+rev=a3ec2b2";
+      version = "0.0.0+rev=v0.7.6";
       src = fetchFromGitHub {
         owner = "uyha";
         repo = "tree-sitter-cmake";
-        rev = "a3ec2b2144daf7132e7ee824d8cab9610523d10f";
+        tag = "v0.7.6";
         hash = "sha256-bhxVq5Kc5aK9pQjx+zGlnBlXyJqASUrljOJjvEP3u20=";
       };
       meta.homepage = "https://github.com/uyha/tree-sitter-cmake";
@@ -391,12 +391,12 @@
       language = "corn";
       version = "0.0.0+rev=4646547";
       src = fetchFromGitHub {
-        owner = "jakestanger";
+        owner = "corn-config";
         repo = "tree-sitter-corn";
         rev = "464654742cbfd3a3de560aba120998f1d5dfa844";
         hash = "sha256-fI7S+TkI2ofQ/Hal4CJ2HAaeQrjOju1rgJvyc6P3t9k=";
       };
-      meta.homepage = "https://github.com/jakestanger/tree-sitter-corn";
+      meta.homepage = "https://github.com/corn-config/tree-sitter-corn";
     };
     cpon = buildGrammar {
       language = "cpon";
@@ -451,11 +451,11 @@
     };
     cuda = buildGrammar {
       language = "cuda";
-      version = "0.0.0+rev=d58080a";
+      version = "0.0.0+rev=v0.21.2";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-cuda";
-        rev = "d58080a327756e4d1d16ec329ba7cb2048f6c6cd";
+        tag = "v0.21.2";
         hash = "sha256-s2qrZx5fEu/I6xE2paX/Nlmgvo6T27qqvy1cI8iznAA=";
       };
       passthru.requires = [
@@ -465,22 +465,22 @@
     };
     cue = buildGrammar {
       language = "cue";
-      version = "0.0.0+rev=eefee1c";
+      version = "0.0.0+rev=v0.2.0";
       src = fetchFromGitHub {
-        owner = "eonpatapon";
+        owner = "cue-lang";
         repo = "tree-sitter-cue";
-        rev = "eefee1c1ee76ccf0d7880814155b67c1738d5f89";
-        hash = "sha256-rLWR245VdbQmlQe6+4w+Hp425ph26r+jpJ/Rx4d/iGg=";
+        tag = "v0.2.0";
+        hash = "sha256-pi4q9j5DLp3Fi+jW10UKK667waoIU60FEZKfgJWtumI=";
       };
-      meta.homepage = "https://github.com/eonpatapon/tree-sitter-cue";
+      meta.homepage = "https://github.com/cue-lang/tree-sitter-cue";
     };
     d = buildGrammar {
       language = "d";
-      version = "0.0.0+rev=64f2793";
+      version = "0.0.0+rev=v0.9.1";
       src = fetchFromGitHub {
         owner = "gdamore";
         repo = "tree-sitter-d";
-        rev = "64f27931b4e6fdd75af1102c79bacbca68a8dacc";
+        tag = "v0.9.1";
         hash = "sha256-LNEFFoN9lA3fBgzBDrv3NdADS5UIQYHq851KePl6siE=";
       };
       meta.homepage = "https://github.com/gdamore/tree-sitter-d";
@@ -522,12 +522,12 @@
       language = "dhall";
       version = "0.0.0+rev=6201325";
       src = fetchFromGitHub {
-        owner = "jbellerb";
+        owner = "waves";
         repo = "tree-sitter-dhall";
         rev = "62013259b26ac210d5de1abf64cf1b047ef88000";
         hash = "sha256-4xbz7DDUlLGgLW5V6Yyvo7dkE9MOk3mCQEBTYyRbNuM=";
       };
-      meta.homepage = "https://github.com/jbellerb/tree-sitter-dhall";
+      meta.homepage = "https://github.com/waves/tree-sitter-dhall";
     };
     diff = buildGrammar {
       language = "diff";
@@ -582,6 +582,7 @@
         rev = "80327abbba6f47530edeb0df9f11bd5d5c93c14d";
         hash = "sha256-sepmaKnpbj/bgMBa06ksQFOMPtcCqGaINiJqFBJN/0Y=";
       };
+      generate = true;
       meta.homepage = "https://github.com/rydesun/tree-sitter-dot";
     };
     doxygen = buildGrammar {
@@ -609,12 +610,12 @@
     };
     earthfile = buildGrammar {
       language = "earthfile";
-      version = "0.0.0+rev=5baef88";
+      version = "0.0.0+rev=19724a9";
       src = fetchFromGitHub {
         owner = "glehmann";
         repo = "tree-sitter-earthfile";
-        rev = "5baef88717ad0156fd29a8b12d0d8245bb1096a8";
-        hash = "sha256-eeXzc+thSPey7r59QkJd5jgchZRhSwT5isSljYLBQ8k=";
+        rev = "19724a996d344665aac0a3901badb2e278796bf7";
+        hash = "sha256-9q6lA1s28ra7BLqvTRU8DrjIq1XChoyKTCdwLveAO+s=";
       };
       meta.homepage = "https://github.com/glehmann/tree-sitter-earthfile";
     };
@@ -661,16 +662,17 @@
         rev = "f742f2fe327463335e8671a87c0b9b396905d1d1";
         hash = "sha256-UPq62MkfGFh9m/UskoB9uBDIYOcotITCJXDyrbg/wKY=";
       };
+      generate = true;
       meta.homepage = "https://github.com/connorlay/tree-sitter-eex";
     };
     elixir = buildGrammar {
       language = "elixir";
-      version = "0.0.0+rev=549a016";
+      version = "0.0.0+rev=2dbaf8f";
       src = fetchFromGitHub {
         owner = "elixir-lang";
         repo = "tree-sitter-elixir";
-        rev = "549a016863d32733e3ec0e6d47a05d8f8076d2d6";
-        hash = "sha256-CHDk64JNhSefIMBOERKSM/nJ+234c/MUzIyyjwiQ4uU=";
+        rev = "2dbaf8faffd060ae5adf5d7bddcdcd66597b7093";
+        hash = "sha256-IXE6vqJA+1fz4JuasEefUDXlGzW9hOC5Rl6sq7k70uk=";
       };
       meta.homepage = "https://github.com/elixir-lang/tree-sitter-elixir";
     };
@@ -720,22 +722,22 @@
     };
     enforce = buildGrammar {
       language = "enforce";
-      version = "0.0.0+rev=f6daecc";
+      version = "0.0.0+rev=v0.4.1";
       src = fetchFromGitHub {
         owner = "simonvic";
         repo = "tree-sitter-enforce";
-        rev = "f6daeccf744141c13b4a94c39d7de22307173735";
+        tag = "v0.4.1";
         hash = "sha256-3Gsqh0JlorY/+RB8Fh/fdT9qHVaw/vV+meiEe7XbhJo=";
       };
       meta.homepage = "https://github.com/simonvic/tree-sitter-enforce";
     };
     erlang = buildGrammar {
       language = "erlang";
-      version = "0.0.0+rev=050f27b";
+      version = "0.0.0+rev=0.23.0";
       src = fetchFromGitHub {
         owner = "WhatsApp";
         repo = "tree-sitter-erlang";
-        rev = "050f27b277519c217b370b25e1977f1fa5da3027";
+        tag = "0.23.0";
         hash = "sha256-FWug6xsj3qKy4LuyJdGQPCWFJ8DR2jyZc5cO4xKxJK4=";
       };
       meta.homepage = "https://github.com/WhatsApp/tree-sitter-erlang";
@@ -973,6 +975,7 @@
         rev = "f4685bf11ac466dd278449bcfe5fd014e94aa504";
         hash = "sha256-MjoY1tlVZgN6JqoTjhhg0zSdHzc8yplMr8824sfIKp8=";
       };
+      generate = true;
       meta.homepage = "https://github.com/shunsambongi/tree-sitter-gitignore";
     };
     gleam = buildGrammar {
@@ -1001,26 +1004,26 @@
       language = "glimmer_javascript";
       version = "0.0.0+rev=d9cf7a2";
       src = fetchFromGitHub {
-        owner = "NullVoxPopuli";
+        owner = "ember-tooling";
         repo = "tree-sitter-glimmer-javascript";
         rev = "d9cf7a2f1dad3c6b660148eaf77e955d418fdb8b";
         hash = "sha256-gvs85PiyNov10Ar0JytOzjmJQVOeVx74ZQSbV+XUKa4=";
       };
-      meta.homepage = "https://github.com/NullVoxPopuli/tree-sitter-glimmer-javascript";
+      meta.homepage = "https://github.com/ember-tooling/tree-sitter-glimmer-javascript";
     };
     glimmer_typescript = buildGrammar {
       language = "glimmer_typescript";
-      version = "0.0.0+rev=12d9894";
+      version = "0.0.0+rev=d4485f6";
       src = fetchFromGitHub {
-        owner = "NullVoxPopuli";
+        owner = "ember-tooling";
         repo = "tree-sitter-glimmer-typescript";
-        rev = "12d98944c1d5077b957cbdb90d663a7c4d50118c";
-        hash = "sha256-3cJI6vcbU62kUIhphprNeAl9RyY9TThrzVeArdLfxnI=";
+        rev = "d4485f6d69392428cd8bbb4cbc035ddea5520ad5";
+        hash = "sha256-/Iy+nWYtiSXhwZBL1RD1eqYFyTvA0M4MxC3DCzDZVsw=";
       };
       passthru.requires = [
         "typescript"
       ];
-      meta.homepage = "https://github.com/NullVoxPopuli/tree-sitter-glimmer-typescript";
+      meta.homepage = "https://github.com/ember-tooling/tree-sitter-glimmer-typescript";
     };
     glsl = buildGrammar {
       language = "glsl";
@@ -1060,12 +1063,12 @@
     };
     go = buildGrammar {
       language = "go";
-      version = "0.0.0+rev=228db22";
+      version = "0.0.0+rev=v0.25.2";
       src = fetchFromGitHub {
         owner = "stefanvanburen";
         repo = "tree-sitter-go";
-        rev = "228db229cbf039a2adddb7c74fae11a45c11cbc4";
-        hash = "sha256-NO2vA2S4AwXa167ji4rHmEv5dCtvPW+lYO08mU0sHJg=";
+        tag = "v0.25.2";
+        hash = "sha256-+TKP6tfqBT+jvYt4Btbluu3btbkwYnT5WC3Q3sELF6A=";
       };
       meta.homepage = "https://github.com/stefanvanburen/tree-sitter-go";
     };
@@ -1133,6 +1136,7 @@
         rev = "949a8a470559543857a62102c84700d291fc984c";
         hash = "sha256-Tode7W05xaOKKD5QOp3rayFgLEOiMJUeGpVsIrizxto=";
       };
+      generate = true;
       meta.homepage = "https://github.com/omertuc/tree-sitter-go-work";
     };
     gpg = buildGrammar {
@@ -1155,18 +1159,19 @@
         rev = "5e66e961eee421786bdda8495ed1db045e06b5fe";
         hash = "sha256-NvE9Rpdp4sALqKSRWJpqxwl6obmqnIIdvrL1nK5peXc=";
       };
+      generate = true;
       meta.homepage = "https://github.com/bkegley/tree-sitter-graphql";
     };
     gren = buildGrammar {
       language = "gren";
       version = "0.0.0+rev=cecd8ce";
       src = fetchFromGitHub {
-        owner = "MaeBrooks";
+        owner = "gren-lang";
         repo = "tree-sitter-gren";
         rev = "cecd8ce9b18f1803d37682f33b6224978fd04d31";
         hash = "sha256-E96GzFmQDEb3Uq6sEThxqpRwqEH+JwE/hJ0xM1r2VjI=";
       };
-      meta.homepage = "https://github.com/MaeBrooks/tree-sitter-gren";
+      meta.homepage = "https://github.com/gren-lang/tree-sitter-gren";
     };
     groovy = buildGrammar {
       language = "groovy";
@@ -1210,6 +1215,7 @@
         rev = "1a7ded90288189746c54861ac144ede97df95081";
         hash = "sha256-CaP4AgWHfUilze6HREQR3ah3AiOpphpFsxEkjp/Gs38=";
       };
+      generate = true;
       meta.homepage = "https://github.com/slackhq/tree-sitter-hack";
     };
     hare = buildGrammar {
@@ -1260,12 +1266,12 @@
       language = "heex";
       version = "0.0.0+rev=5842537";
       src = fetchFromGitHub {
-        owner = "connorlay";
+        owner = "phoenixframework";
         repo = "tree-sitter-heex";
         rev = "5842537f734d7c12685bf27d6005313e3e5a47a0";
         hash = "sha256-1p2drpkA+5o+WSH5cv+zPVx30lNhQ9bqX5JHA0YSS2Y=";
       };
-      meta.homepage = "https://github.com/connorlay/tree-sitter-heex";
+      meta.homepage = "https://github.com/phoenixframework/tree-sitter-heex";
     };
     helm = buildGrammar {
       language = "helm";
@@ -1288,6 +1294,7 @@
         rev = "02fa3b79b3ff9a296066da6277adfc3f26cbc9e0";
         hash = "sha256-NsTf3DR3gHVMYZDmTNvThB5bJcDwTcJ1+3eJhvsiDn8=";
       };
+      generate = true;
       passthru.requires = [
         "json"
       ];
@@ -1364,12 +1371,12 @@
     };
     hurl = buildGrammar {
       language = "hurl";
-      version = "0.0.0+rev=83defb6";
+      version = "0.0.0+rev=v1.8.0";
       src = fetchFromGitHub {
         owner = "pfeiferj";
         repo = "tree-sitter-hurl";
-        rev = "83defb6c6577442ffdf313f0e464e1524094ea01";
-        hash = "sha256-Iw7Wo/Er1YYlJj1C6lB4DoyAqk+OrMyxq5DbtmS91wk=";
+        tag = "v1.8.0";
+        hash = "sha256-3CUxaokNyayxxZ8u2LVXBmaiVuzCJL5UarE/cKlYVZw=";
       };
       meta.homepage = "https://github.com/pfeiferj/tree-sitter-hurl";
     };
@@ -1397,11 +1404,11 @@
     };
     idris = buildGrammar {
       language = "idris";
-      version = "0.0.0+rev=5104c80";
+      version = "0.0.0+rev=v0.1.0";
       src = fetchFromGitHub {
         owner = "kayhide";
         repo = "tree-sitter-idris";
-        rev = "5104c80fda9cb767f8d8000452c38ddf09ecb382";
+        tag = "v0.1.0";
         hash = "sha256-U7mzr4w3rOMUkOT1+MYQ+MJZ09kBb3EoNcL1QndQS5I=";
       };
       meta.homepage = "https://github.com/kayhide/tree-sitter-idris";
@@ -1466,12 +1473,12 @@
     };
     javadoc = buildGrammar {
       language = "javadoc";
-      version = "0.0.0+rev=d2b4d37";
+      version = "0.0.0+rev=13287f1";
       src = fetchFromGitHub {
         owner = "rmuir";
         repo = "tree-sitter-javadoc";
-        rev = "d2b4d375f354aa70cd61fad28c62e80dd84e3ad2";
-        hash = "sha256-y+EuUUS1gdAde1YLl289d1INemAgSGZDtjTITDCY6ss=";
+        rev = "13287f1ea408d1f3a7f88b7fcc72c2b4e64e3e0f";
+        hash = "sha256-7b0XxPHlrERrJl/Q0nUpP2Xq9a8JhjI5TlRSKVUcN2w=";
       };
       meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
     };
@@ -1533,6 +1540,7 @@
         rev = "c204e36d2c3c6fce1f57950b12cabcc24e5cc4d9";
         hash = "sha256-WEsiDsZEFTGC3s0awYE8rN/fsRML7CePKOXUbL+Fujc=";
       };
+      generate = true;
       meta.homepage = "https://github.com/flurie/tree-sitter-jq";
     };
     jsdoc = buildGrammar {
@@ -1594,21 +1602,21 @@
       language = "just";
       version = "0.0.0+rev=5685543";
       src = fetchFromGitHub {
-        owner = "IndianBoy42";
+        owner = "casey";
         repo = "tree-sitter-just";
         rev = "5685543a6e64f66335e25518c9ae8ffa1dae3d01";
         hash = "sha256-lrW5E+HIqrDSWZ4+KOjIc80/wYm/WV9ZOfdLXxPIbX4=";
       };
-      meta.homepage = "https://github.com/IndianBoy42/tree-sitter-just";
+      meta.homepage = "https://github.com/casey/tree-sitter-just";
     };
     kcl = buildGrammar {
       language = "kcl";
-      version = "0.0.0+rev=28e40b9";
+      version = "0.0.0+rev=v0.2.0";
       src = fetchFromGitHub {
         owner = "kcl-lang";
         repo = "tree-sitter-kcl";
-        rev = "28e40b9df67f0f463dacccb65d0d0ed3721a4de2";
-        hash = "sha256-yNG4S82R3HDIZkmPs11+2bwb9Fofcd1+/y8fqAyFvPM=";
+        tag = "v0.2.0";
+        hash = "sha256-t/l53/raeq1ebG9QU+CgUGdw+iX0FACNNaIh8iIffSk=";
       };
       meta.homepage = "https://github.com/kcl-lang/tree-sitter-kcl";
     };
@@ -1758,11 +1766,11 @@
     };
     liquidsoap = buildGrammar {
       language = "liquidsoap";
-      version = "0.0.0+rev=270e01c";
+      version = "0.0.0+rev=v1.2.5";
       src = fetchFromGitHub {
         owner = "savonet";
         repo = "tree-sitter-liquidsoap";
-        rev = "270e01c2b590b79d48955df1e02b8431ae9d5356";
+        tag = "v1.2.5";
         hash = "sha256-eEKw0g8dx85hZFDsJJ2PxbRslgCCa3DQ7dXJTiy+/xM=";
       };
       meta.homepage = "https://github.com/savonet/tree-sitter-liquidsoap";
@@ -1876,23 +1884,23 @@
     };
     matlab = buildGrammar {
       language = "matlab";
-      version = "0.0.0+rev=1bdb8cf";
+      version = "0.0.0+rev=04fc94a";
       src = fetchFromGitHub {
         owner = "acristoffers";
         repo = "tree-sitter-matlab";
-        rev = "1bdb8cf5e73620892a199f659ceb9c06d02e4b2f";
-        hash = "sha256-XY+ssw17LFZbwreI4pNRy7mr3quiYDagCClLJauUAQE=";
+        rev = "04fc94a9e317dc012e209b9370ec753e69c89834";
+        hash = "sha256-KPta8R4EejyjUS5xCdPlrm/rXx2Mv7Keu9W/FkdrnA4=";
       };
       meta.homepage = "https://github.com/acristoffers/tree-sitter-matlab";
     };
     menhir = buildGrammar {
       language = "menhir";
-      version = "0.0.0+rev=c627248";
+      version = "0.0.0+rev=v0.6.1";
       src = fetchFromGitHub {
         owner = "tmcgilchrist";
         repo = "tree-sitter-menhir";
-        rev = "c627248d76a61be0bd8114f0b11e6320eb83666e";
-        hash = "sha256-fM5YLdtHMqY49yctIizrGUJ7dyZeHuZJianJQGNdIWU=";
+        tag = "v0.6.1";
+        hash = "sha256-+BC2p9ziuyLlwJS8AOJXVb+Ru4tuL1HJH7evnmB+G6Q=";
       };
       meta.homepage = "https://github.com/tmcgilchrist/tree-sitter-menhir";
     };
@@ -1920,12 +1928,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=e20d416";
+      version = "0.0.0+rev=79ca0a3";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "e20d4161cf6bc4d5785226460b386c396b506161";
-        hash = "sha256-kFdntQzTzIN20dsncg7xt6UcFocSS9b8hb0NJO/q/6s=";
+        rev = "79ca0a377ddcdd48d512612e87ea6e654a74bf0c";
+        hash = "sha256-i5hDQgr/Uph+p2Uv1HBDWh17yGbakORmN1MoE9Dqkc4=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -1997,16 +2005,17 @@
         rev = "0a95cfdc0745b6ae82f60d3a339b37f19b7b9267";
         hash = "sha256-e/LpQUL3UHHko4QvMeT40LCvPZRT7xTGZ9z1Zaboru4=";
       };
+      generate = true;
       meta.homepage = "https://github.com/alemuller/tree-sitter-ninja";
     };
     nix = buildGrammar {
       language = "nix";
-      version = "0.0.0+rev=5c5a01a";
+      version = "0.0.0+rev=a122db1";
       src = fetchFromGitHub {
         owner = "nix-community";
         repo = "tree-sitter-nix";
-        rev = "5c5a01a977ff641f8a239fa543a0e1ef2b0c5511";
-        hash = "sha256-GDwc0Cj1iJaw5BuwGPW9G/z0fmnpy/eHGl5zEPbeXd0=";
+        rev = "a122db16a4d7886c838f5ecc2183d38e35fdb921";
+        hash = "sha256-qd/9fB/oNGaf1svwaH+2Q9OSEzgCNArCNRL2W26X418=";
       };
       meta.homepage = "https://github.com/nix-community/tree-sitter-nix";
     };
@@ -2023,12 +2032,12 @@
     };
     nu = buildGrammar {
       language = "nu";
-      version = "0.0.0+rev=5a5f9c2";
+      version = "0.0.0+rev=9981702";
       src = fetchFromGitHub {
         owner = "nushell";
         repo = "tree-sitter-nu";
-        rev = "5a5f9c25f9c356f703a637bb3658248a29713684";
-        hash = "sha256-7Yj4AypDPq8HpJ8iQWMicYZIKneB4AACzivPXLMJGiE=";
+        rev = "99817023fe9be1c56d1723112b757a9aa6217f3c";
+        hash = "sha256-2IU+uG6ES0o1z1GoJpQXq8iXhnzKQWZpjWvoWcDN210=";
       };
       meta.homepage = "https://github.com/nushell/tree-sitter-nu";
     };
@@ -2059,24 +2068,24 @@
     };
     ocaml = buildGrammar {
       language = "ocaml";
-      version = "0.0.0+rev=a1c562e";
+      version = "0.0.0+rev=v0.26.0";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "a1c562e73ab787dcc69fdc2e5510c53bbce5364f";
-        hash = "sha256-Vt7VE7qJ92f3lwcPkHfGeW9HxfO2uh/1s9B8TVZSXG8=";
+        tag = "v0.26.0";
+        hash = "sha256-l2MTyECFscDh79fcCrz7WrJFok9WrXI2LgL+1Sc/pwk=";
       };
       location = "grammars/ocaml";
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-ocaml";
     };
     ocaml_interface = buildGrammar {
       language = "ocaml_interface";
-      version = "0.0.0+rev=a1c562e";
+      version = "0.0.0+rev=v0.26.0";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "a1c562e73ab787dcc69fdc2e5510c53bbce5364f";
-        hash = "sha256-Vt7VE7qJ92f3lwcPkHfGeW9HxfO2uh/1s9B8TVZSXG8=";
+        tag = "v0.26.0";
+        hash = "sha256-l2MTyECFscDh79fcCrz7WrJFok9WrXI2LgL+1Sc/pwk=";
       };
       location = "grammars/interface";
       passthru.requires = [
@@ -2088,13 +2097,13 @@
       language = "ocamllex";
       version = "0.0.0+rev=64d543e";
       src = fetchFromGitHub {
-        owner = "atom-ocaml";
+        owner = "314eter";
         repo = "tree-sitter-ocamllex";
         rev = "64d543e98b4092e2efe5d0c93d78ff4db9cbff39";
         hash = "sha256-11fcvNtvz06HpkCe+Y37y8LhSgta9O5LSIB0sMKzOZg=";
       };
       generate = true;
-      meta.homepage = "https://github.com/atom-ocaml/tree-sitter-ocamllex";
+      meta.homepage = "https://github.com/314eter/tree-sitter-ocamllex";
     };
     odin = buildGrammar {
       language = "odin";
@@ -2109,11 +2118,11 @@
     };
     pascal = buildGrammar {
       language = "pascal";
-      version = "0.0.0+rev=3a274dc";
+      version = "0.0.0+rev=v0.10.3";
       src = fetchFromGitHub {
         owner = "Isopod";
         repo = "tree-sitter-pascal";
-        rev = "3a274dce7346b7d5e3238ff7450e0a45c0701d78";
+        tag = "v0.10.3";
         hash = "sha256-+82l1XDu7uLlNBfjlvGmGN1lhmwbFYnsANVn90ZQpGw=";
       };
       meta.homepage = "https://github.com/Isopod/tree-sitter-pascal";
@@ -2142,23 +2151,23 @@
     };
     perl = buildGrammar {
       language = "perl";
-      version = "0.0.0+rev=958801e";
+      version = "0.0.0+rev=v2.1.4";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-perl";
-        rev = "958801eabfa4c0e4e5d7fc618d76836b65ef43a9";
-        hash = "sha256-9wVG5nVeQXxT1IBbtFLNpU/Bw8pwHQQ66pqIFKik1OU=";
+        tag = "v2.1.4";
+        hash = "sha256-JKP9GII4h4Q26tV6twarMqtnBjZpHa+xaHub/iaLAoY=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
     };
     php = buildGrammar {
       language = "php";
-      version = "0.0.0+rev=c1e1349";
+      version = "0.0.0+rev=v0.25.2";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        rev = "c1e13490bd656b8869cd47e6f74997ed46750a08";
+        tag = "v0.25.2";
         hash = "sha256-gHEWu+kN6gGJSl15R04NBo4XFaBplIPytmL06YyPRh0=";
       };
       location = "php";
@@ -2169,11 +2178,11 @@
     };
     php_only = buildGrammar {
       language = "php_only";
-      version = "0.0.0+rev=c1e1349";
+      version = "0.0.0+rev=v0.25.2";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        rev = "c1e13490bd656b8869cd47e6f74997ed46750a08";
+        tag = "v0.25.2";
         hash = "sha256-gHEWu+kN6gGJSl15R04NBo4XFaBplIPytmL06YyPRh0=";
       };
       location = "php_only";
@@ -2203,11 +2212,11 @@
     };
     pkl = buildGrammar {
       language = "pkl";
-      version = "0.0.0+rev=438dc0d";
+      version = "0.0.0+rev=v0.22.0";
       src = fetchFromGitHub {
         owner = "apple";
         repo = "tree-sitter-pkl";
-        rev = "438dc0ddd3785ffa4d173a91fa956e193957d022";
+        tag = "v0.22.0";
         hash = "sha256-2quZj51vgNbqxWxEdwkqasPXUvz1+AXJOQI+byUU9q0=";
       };
       meta.homepage = "https://github.com/apple/tree-sitter-pkl";
@@ -2259,11 +2268,11 @@
     };
     powershell = buildGrammar {
       language = "powershell";
-      version = "0.0.0+rev=65ea691";
+      version = "0.0.0+rev=v0.26.6";
       src = fetchFromGitHub {
         owner = "airbus-cert";
         repo = "tree-sitter-powershell";
-        rev = "65ea6919e816a7ac142acec7ee72757f89db8439";
+        tag = "v0.26.6";
         hash = "sha256-MdOlNOK/PORBGs9QW8lNqzyDXa+qBjbCKRdjnH7wLwc=";
       };
       meta.homepage = "https://github.com/airbus-cert/tree-sitter-powershell";
@@ -2314,11 +2323,11 @@
     };
     proto = buildGrammar {
       language = "proto";
-      version = "0.0.0+rev=68a898a";
+      version = "0.0.0+rev=0.6.1";
       src = fetchFromGitHub {
         owner = "coder3101";
         repo = "tree-sitter-proto";
-        rev = "68a898a1715f1b0fce0d21ae6d1f4e24c60fcb2c";
+        tag = "0.6.1";
         hash = "sha256-U0FGnWXEZ2scsPrnsUeZe5HhgkwHB92dv/7c9w9RRbM=";
       };
       meta.homepage = "https://github.com/coder3101/tree-sitter-proto";
@@ -2351,12 +2360,12 @@
     };
     pug = buildGrammar {
       language = "pug";
-      version = "0.0.0+rev=13e9195";
+      version = "0.0.0+rev=27d9808";
       src = fetchFromGitHub {
         owner = "zealot128";
         repo = "tree-sitter-pug";
-        rev = "13e9195370172c86a8b88184cc358b23b677cc46";
-        hash = "sha256-Yk1oBv9Flz+QX5tyFZwx0y67I5qgbnLhwYuAvLi9eV8=";
+        rev = "27d9808b06cd63b3ec0f04aa4ea2e1932bd334aa";
+        hash = "sha256-OABjNcn6/6hn1wDfO7QeDIRYgD88fnSu4S6LyOwyQMI=";
       };
       meta.homepage = "https://github.com/zealot128/tree-sitter-pug";
     };
@@ -2428,11 +2437,11 @@
     };
     qmljs = buildGrammar {
       language = "qmljs";
-      version = "0.0.0+rev=de96ed6";
+      version = "0.0.0+rev=0.3.1";
       src = fetchFromGitHub {
         owner = "yuja";
         repo = "tree-sitter-qmljs";
-        rev = "de96ed62abded51fcdfcbeaaa120e0dd0d20c697";
+        tag = "0.3.1";
         hash = "sha256-Yn3/adOETfPHBVCIVfI5qXUwC2wQr14pbhK2aUtdCiY=";
       };
       meta.homepage = "https://github.com/yuja/tree-sitter-qmljs";
@@ -2450,23 +2459,23 @@
     };
     r = buildGrammar {
       language = "r";
-      version = "0.0.0+rev=58a2279";
+      version = "0.0.0+rev=v1.3.0";
       src = fetchFromGitHub {
         owner = "r-lib";
         repo = "tree-sitter-r";
-        rev = "58a22794466c0fc15b0d3b40531db751593721e8";
-        hash = "sha256-OHmCctvFOmmL4JmjuvawR45dourXmII7Cx7hLlUCDtI=";
+        tag = "v1.3.0";
+        hash = "sha256-KSmrEe1W7gAowfVz9wVqfgm7p1ekMiLLrjdPuMX0Rb8=";
       };
       meta.homepage = "https://github.com/r-lib/tree-sitter-r";
     };
     racket = buildGrammar {
       language = "racket";
-      version = "0.0.0+rev=b3cbbde";
+      version = "0.0.0+rev=5306401";
       src = fetchFromGitHub {
         owner = "6cdh";
         repo = "tree-sitter-racket";
-        rev = "b3cbbde75ce2de3079e33c7fe90bd41b1d45be48";
-        hash = "sha256-QSlMxijWwYOtZPjZF1KpqLXbmu15e2g7JXp6ABaP6AY=";
+        rev = "530640107e733f2fcac6ba63c505331d886b45d4";
+        hash = "sha256-Hj2LlMZH3rz8OYKU9JoMKLu73IEIf+ERNJnZLL/ZTcU=";
       };
       meta.homepage = "https://github.com/6cdh/tree-sitter-racket";
     };
@@ -2505,11 +2514,11 @@
     };
     rbs = buildGrammar {
       language = "rbs";
-      version = "0.0.0+rev=ff2d917";
+      version = "0.0.0+rev=v0.2.3";
       src = fetchFromGitHub {
         owner = "joker1007";
         repo = "tree-sitter-rbs";
-        rev = "ff2d91789c0edec421b5c51bad79f59a2abfa81e";
+        tag = "v0.2.3";
         hash = "sha256-BEcsqWF0V1tfp1EqQgNJr/ZUO5SAlMoqjGRs0ztcxsc=";
       };
       meta.homepage = "https://github.com/joker1007/tree-sitter-rbs";
@@ -2600,16 +2609,17 @@
         rev = "1a74dc0ed731ad07db39f063e2c5a6fe528cae7f";
         hash = "sha256-sCjSS6iunij2SXHNzQcTq0HKawH9i5h/vQ6yl77opXw=";
       };
+      generate = true;
       meta.homepage = "https://github.com/bamonroe/tree-sitter-rnoweb";
     };
     robot = buildGrammar {
       language = "robot";
-      version = "0.0.0+rev=v1.3.0";
+      version = "0.0.0+rev=85c0bf6";
       src = fetchFromGitHub {
         owner = "Hubro";
         repo = "tree-sitter-robot";
-        tag = "v1.3.0";
-        hash = "sha256-GJTZMIOrEXsfVzVigF2XKKDxchkOGv0zEya5o9k5ZnY=";
+        rev = "85c0bf63b7146292404974e6b01d3f5cb2c80708";
+        hash = "sha256-yd+GtQeEsm2+QXVzuDZGCNlBvSlDzHleyVpBccmVmqU=";
       };
       meta.homepage = "https://github.com/Hubro/tree-sitter-robot";
     };
@@ -2626,12 +2636,12 @@
     };
     roc = buildGrammar {
       language = "roc";
-      version = "0.0.0+rev=40e52f3";
+      version = "0.0.0+rev=dbff3e8";
       src = fetchFromGitHub {
         owner = "faldor20";
         repo = "tree-sitter-roc";
-        rev = "40e52f343f1b1f270d6ecb2ca898ca9b8cba6936";
-        hash = "sha256-TugDNG21Y4VutMvqQJ6iEyozqcFIdFPDbpV87hqymdM=";
+        rev = "dbff3e8d78c7c2defd727188466fc91d4ee61ca8";
+        hash = "sha256-QKH2vCKsMoJ389sPXB6afrV+h6izqmYstRAFpzlWVR4=";
       };
       meta.homepage = "https://github.com/faldor20/tree-sitter-roc";
     };
@@ -2672,12 +2682,12 @@
       language = "runescript";
       version = "0.0.0+rev=cf85bbd";
       src = fetchFromGitHub {
-        owner = "2004Scape";
+        owner = "LostCityRS";
         repo = "tree-sitter-runescript";
         rev = "cf85bbd5da0c5ad243301d889c7f84d790a4cae4";
         hash = "sha256-LRHTy5XMU2FOru7YrFlwuDU7brtnI/8RhAdQnY7Fkpk=";
       };
-      meta.homepage = "https://github.com/2004Scape/tree-sitter-runescript";
+      meta.homepage = "https://github.com/LostCityRS/tree-sitter-runescript";
     };
     rust = buildGrammar {
       language = "rust";
@@ -2692,12 +2702,12 @@
     };
     scala = buildGrammar {
       language = "scala";
-      version = "0.0.0+rev=f5d6aad";
+      version = "0.0.0+rev=v0.26.1";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-scala";
-        rev = "f5d6aad9c5f1b77c547b39b094c279ec31611437";
-        hash = "sha256-hPvRYQ+r+deGcABGC/3FyYCd/j0Rl36SNuEItkfB5iQ=";
+        tag = "v0.26.15";
+        hash = "sha256-7LrhFuJ7w9LeP59S2w2/Ky6oTEqfo9UWBqNOJySWgzg=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
     };
@@ -2714,12 +2724,12 @@
     };
     scheme = buildGrammar {
       language = "scheme";
-      version = "0.0.0+rev=45c7246";
+      version = "0.0.0+rev=v0.25.0";
       src = fetchFromGitHub {
         owner = "6cdh";
         repo = "tree-sitter-scheme";
-        rev = "45c72463ac4260ef6e07d1c0642ed43d4e9957b4";
-        hash = "sha256-O5OgzuYtAeSx33JYmxg5GoIV7nUB9iGm1nEcJjJ+rA0=";
+        tag = "v0.25.0";
+        hash = "sha256-9ojQeXMX3qsq9gNflgy4WCn07t5WE2BpciwN+L/ogCw=";
       };
       meta.homepage = "https://github.com/6cdh/tree-sitter-scheme";
     };
@@ -2732,6 +2742,7 @@
         rev = "c478c6868648eff49eb04a4df90d703dc45b312a";
         hash = "sha256-BFtMT6eccBWUyq6b8UXRAbB1R1XD3CrrFf1DM3aUI5c=";
       };
+      generate = true;
       passthru.requires = [
         "css"
       ];
@@ -2896,12 +2907,12 @@
     };
     sql = buildGrammar {
       language = "sql";
-      version = "0.0.0+rev=2d08852";
+      version = "0.0.0+rev=df94628";
       src = fetchFromGitHub {
         owner = "derekstride";
         repo = "tree-sitter-sql";
-        rev = "2d088525f3f986108d969dab526a0d7129281e24";
-        hash = "sha256-WX5KyOFYlDm5aM5c8qCeYEDA2JqUBnIhQmFmGRhR7z8=";
+        rev = "df94628d6880d4850573bd8e632959b118c457de";
+        hash = "sha256-249iim+1QLzamb0qZNXdn60UZrOBVd3sHMt54EyHsYA=";
       };
       meta.homepage = "https://github.com/derekstride/tree-sitter-sql";
     };
@@ -2973,11 +2984,11 @@
     };
     superhtml = buildGrammar {
       language = "superhtml";
-      version = "0.0.0+rev=b00f3d2";
+      version = "0.0.0+rev=v0.7.1";
       src = fetchFromGitHub {
         owner = "kristoff-it";
         repo = "superhtml";
-        rev = "b00f3d25e7e8103d18c08961ca39be7c282923ed";
+        tag = "v0.7.1";
         hash = "sha256-m1a6lQ4UrXNHzAd8LTl9X53O1gEu4boYClrzCgmNV5w=";
       };
       location = "tree-sitter-superhtml";
@@ -2992,6 +3003,7 @@
         rev = "f4586b35ac8548667a9aaa4eae44456c1f43d032";
         hash = "sha256-Fn/pF8yvU+Ll7WmoMHnEcNxb3dsfNhuKhXA1UgXeviA=";
       };
+      generate = true;
       meta.homepage = "https://github.com/connorlay/tree-sitter-surface";
     };
     svelte = buildGrammar {
@@ -3037,6 +3049,7 @@
         rev = "440d5f913d9465c9c776a1bd92334d32febcf065";
         hash = "sha256-AGhGYomrMe6Wj+EHLQT4v0BiU4jxhxXpVQkU2xU/1ZI=";
       };
+      generate = true;
       meta.homepage = "https://github.com/RaafatTurki/tree-sitter-sxhkdrc";
     };
     systemtap = buildGrammar {
@@ -3052,23 +3065,23 @@
     };
     systemverilog = buildGrammar {
       language = "systemverilog";
-      version = "0.0.0+rev=ad3921b";
+      version = "0.0.0+rev=2cb57bd";
       src = fetchFromGitHub {
         owner = "gmlarumbe";
         repo = "tree-sitter-systemverilog";
-        rev = "ad3921ba232ba50cf95935bf07554b63b39a1e39";
-        hash = "sha256-5y/Rer7CPNlO1O4O98mlMFnZvvUT2pMW7VsWWOYsT+4=";
+        rev = "2cb57bd63138f79f9c96ba59f7ac168c44550500";
+        hash = "sha256-ltZS+oQGloLFA8BplPmPbtAs6cWoqDNFuAp8pqcO/oU=";
       };
       meta.homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
     };
     t32 = buildGrammar {
       language = "t32";
-      version = "0.0.0+rev=d36444f";
+      version = "0.0.0+rev=v10.0.0";
       src = fetchFromGitHub {
         owner = "xasc";
         repo = "tree-sitter-t32";
-        rev = "d36444f35ca71cc2dbd4c7db6ef872281fafedd1";
-        hash = "sha256-t54fDbuzHfuL3pPgJrnuFb1Eg0r2TvoF0uQMRwCiExE=";
+        tag = "v10.0.0";
+        hash = "sha256-2hev+G+wDfrPlSjsgCKAg5/xvHF90ggWEnHICKl30e4=";
       };
       meta.homepage = "https://github.com/xasc/tree-sitter-t32";
     };
@@ -3119,23 +3132,23 @@
     };
     templ = buildGrammar {
       language = "templ";
-      version = "0.0.0+rev=825362e";
+      version = "0.0.0+rev=2121fb0";
       src = fetchFromGitHub {
         owner = "vrischmann";
         repo = "tree-sitter-templ";
-        rev = "825362ec1c6974e5403bf1a9f8773a6ad1ecd492";
-        hash = "sha256-q74eFEyV1nghyLNnHFMfFXaiMjtvx/E77etqIR3Mnw4=";
+        rev = "2121fb047a93c1778d5786a4bf4107780839e1c5";
+        hash = "sha256-rwbAzH8BeDO46EJT0Dd54mNccHSJcEEf0gd+rvebc88=";
       };
       meta.homepage = "https://github.com/vrischmann/tree-sitter-templ";
     };
     tera = buildGrammar {
       language = "tera";
-      version = "0.0.0+rev=5fff136";
+      version = "0.0.0+rev=v0.1.3";
       src = fetchFromGitHub {
         owner = "uncenter";
         repo = "tree-sitter-tera";
-        rev = "5fff1363a3e474765ee8dfd546630c2a8a7c6cc4";
-        hash = "sha256-44OU5GwnxV9ilUvVvb5XFAcLqh53jCxg2Dw7BP604zs=";
+        tag = "v0.1.3";
+        hash = "sha256-uBSVxsn36GZAaHDS5z35cScdhOPMFHpCBPtdl20SiAw=";
       };
       meta.homepage = "https://github.com/uncenter/tree-sitter-tera";
     };
@@ -3143,7 +3156,7 @@
       language = "terraform";
       version = "0.0.0+rev=64ad627";
       src = fetchFromGitHub {
-        owner = "MichaHoffmann";
+        owner = "tree-sitter-grammars";
         repo = "tree-sitter-hcl";
         rev = "64ad62785d442eb4d45df3a1764962dafd5bc98b";
         hash = "sha256-Wp+2Zqg279kfHV3Lqcn3Gx7+Nl0PH09tya/tQTh70WA=";
@@ -3152,7 +3165,7 @@
       passthru.requires = [
         "hcl"
       ];
-      meta.homepage = "https://github.com/MichaHoffmann/tree-sitter-hcl";
+      meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-hcl";
     };
     textproto = buildGrammar {
       language = "textproto";
@@ -3207,6 +3220,7 @@
         rev = "3937c5cd105ec4127448651a21aef45f52d19609";
         hash = "sha256-OeAh51rcFTiexAraRzIZUR/A8h9RPwKY7rmtc3ZzoRQ=";
       };
+      generate = true;
       meta.homepage = "https://github.com/arnarg/tree-sitter-todotxt";
     };
     toml = buildGrammar {
@@ -3338,23 +3352,22 @@
     };
     unison = buildGrammar {
       language = "unison";
-      version = "0.0.0+rev=f336027";
+      version = "0.0.0+rev=bd38522";
       src = fetchFromGitHub {
         owner = "kylegoetz";
         repo = "tree-sitter-unison";
-        rev = "f3360279ea9e788e52a725b7dec8509bc44cae45";
-        hash = "sha256-PHhAis28cv3KzxHk/VaiLOnxAGIwIs6rd6UTpPE9yMo=";
+        rev = "bd385224a50baa039d0390fc749be0a0a3071b75";
+        hash = "sha256-e4N12UsSnFvhYQjtltyfFpxERcI4dyQapggf4w7WTNM=";
       };
-      generate = true;
       meta.homepage = "https://github.com/kylegoetz/tree-sitter-unison";
     };
     usd = buildGrammar {
       language = "usd";
-      version = "0.0.0+rev=7bbe1e8";
+      version = "0.0.0+rev=v0.8.1";
       src = fetchFromGitHub {
         owner = "ColinKennedy";
         repo = "tree-sitter-usd";
-        rev = "7bbe1e8dc991bd488e6a96f7931316f55a401589";
+        tag = "v0.8.1";
         hash = "sha256-AEt0MpsiatyFfDXBVNkuykXXb38s1EZ4+XgJ30bWc7c=";
       };
       meta.homepage = "https://github.com/ColinKennedy/tree-sitter-usd";
@@ -3391,6 +3404,7 @@
         rev = "dff1b1cf0c80ce625902b90359dbd50be6bfdbde";
         hash = "sha256-2TJJ+69E7FXoe8I2bxJVeSSeN9YTvKnvUi72azZLhy4=";
       };
+      generate = true;
       meta.homepage = "https://github.com/vala-lang/tree-sitter-vala";
     };
     vento = buildGrammar {
@@ -3406,11 +3420,11 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=2c1f70a";
+      version = "0.0.0+rev=v2.1.1";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "2c1f70a3d2fdfb5828fb87d11df58822a1d642bd";
+        tag = "v2.1.1";
         hash = "sha256-4MUbE3sKOndeBRT0G1t9QlaZvLw5I9/7220NZ/cKLuc=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
@@ -3450,11 +3464,11 @@
     };
     vrl = buildGrammar {
       language = "vrl";
-      version = "0.0.0+rev=8cf3be3";
+      version = "0.0.0+rev=v0.2.0";
       src = fetchFromGitHub {
         owner = "belltoy";
         repo = "tree-sitter-vrl";
-        rev = "8cf3be35891e366087c01bef55d3fe96750997a5";
+        tag = "v0.2.0";
         hash = "sha256-w6LT5efpJ98WlAiIaBAWAYbXZRqBSFT3QDx5bMlJJ8A=";
       };
       meta.homepage = "https://github.com/belltoy/tree-sitter-vrl";
@@ -3479,6 +3493,7 @@
         rev = "40259f3c77ea856841a4e0c4c807705f3e4a2b65";
         hash = "sha256-voLkcJ/062hzipb3Ak/mgQvFbrLUJdnXq1IupzjMJXA=";
       };
+      generate = true;
       meta.homepage = "https://github.com/szebniok/tree-sitter-wgsl";
     };
     wgsl_bevy = buildGrammar {
@@ -3582,6 +3597,7 @@
         rev = "2c0e6be8dd4dcb961c345fa35c309ad4f5bd3502";
         hash = "sha256-6EIK1EStHrUHBLZBsZqd1LL05ZAJ6PKUyIzBBsTVjO8=";
       };
+      generate = true;
       meta.homepage = "https://github.com/Hubro/tree-sitter-yang";
     };
     yuck = buildGrammar {
@@ -3608,35 +3624,35 @@
     };
     ziggy = buildGrammar {
       language = "ziggy";
-      version = "0.0.0+rev=4353b20";
+      version = "0.0.0+rev=7fc62a5";
       src = fetchFromGitHub {
         owner = "kristoff-it";
         repo = "ziggy";
-        rev = "4353b20ef2ac750e35c6d68e4eb2a07c2d7cf901";
-        hash = "sha256-7XZNKUrOkpPMge6nDSiEBlUAf7dZLDcVcJ7fHT8fPh4=";
+        rev = "7fc62a537ba3e3a84287025b5b794e0cfaadef2f";
+        hash = "sha256-cRUb4kSZnvvj3N0VyGQr65H2DCllqnb/sSgwJkx1YIA=";
       };
       location = "tree-sitter-ziggy";
       meta.homepage = "https://github.com/kristoff-it/ziggy";
     };
     ziggy_schema = buildGrammar {
       language = "ziggy_schema";
-      version = "0.0.0+rev=4353b20";
+      version = "0.0.0+rev=7fc62a5";
       src = fetchFromGitHub {
         owner = "kristoff-it";
         repo = "ziggy";
-        rev = "4353b20ef2ac750e35c6d68e4eb2a07c2d7cf901";
-        hash = "sha256-7XZNKUrOkpPMge6nDSiEBlUAf7dZLDcVcJ7fHT8fPh4=";
+        rev = "7fc62a537ba3e3a84287025b5b794e0cfaadef2f";
+        hash = "sha256-cRUb4kSZnvvj3N0VyGQr65H2DCllqnb/sSgwJkx1YIA=";
       };
       location = "tree-sitter-ziggy-schema";
       meta.homepage = "https://github.com/kristoff-it/ziggy";
     };
     zsh = buildGrammar {
       language = "zsh";
-      version = "0.0.0+rev=77eee01";
+      version = "0.0.0+rev=v0.64.3";
       src = fetchFromGitHub {
         owner = "georgeharker";
         repo = "tree-sitter-zsh";
-        rev = "77eee01fa3226133e7ae49c2297de558ebb75df0";
+        tag = "v0.64.3";
         hash = "sha256-vWknWbm6AdMWEbL4+t479Pf0HAnX9tR1GGbYu8A/puo=";
       };
       meta.homepage = "https://github.com/georgeharker/tree-sitter-zsh";
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 9eb050654f91..ca6b60a1b9b1 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -52,7 +52,13 @@ let
     inherit buildQueries;
   };
 
-  inherit (generated) parsers queries;
+  inherit (generated) queries;
+
+  parsers = generated.parsers // {
+    hjson = generated.parsers.hjson.overrideAttrs {
+      preBuild = "tree-sitter generate src/grammar.json";
+    };
+  };
 
   queriesWithDeps = lib.mapAttrs (
     lang: query:
