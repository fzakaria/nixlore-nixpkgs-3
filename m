From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gollum: update gems (mustache 1.1.2 -> 1.1.3)
Date: Tue, 15 Dec 2026 13:50:48 +0000
Message-ID: <602781.patch.a637b1a64515@nixpkgs.nixlore.dev>
In-Reply-To: <602781@nixpkgs.nixlore.dev>
References: <602781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602781/commits/a637b1a6451588b5cd978bd94c20bd19186fde17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Google Gemini 4
(cherry picked from commit 2611d281827183c26f1e70e945f8885ea2e91d87)
---
 pkgs/by-name/go/gollum/Gemfile.lock |  63 +++++++++--------
 pkgs/by-name/go/gollum/gemset.nix   | 105 ++++++++++++++--------------
 2 files changed, 86 insertions(+), 82 deletions(-)

diff --git a/pkgs/by-name/go/gollum/Gemfile.lock b/pkgs/by-name/go/gollum/Gemfile.lock
index a8174d6d1b98..9454c08bf3d7 100644
--- a/pkgs/by-name/go/gollum/Gemfile.lock
+++ b/pkgs/by-name/go/gollum/Gemfile.lock
@@ -5,11 +5,11 @@ GEM
     asciidoctor (2.0.26)
     base64 (0.3.0)
     builder (3.3.0)
-    concurrent-ruby (1.3.6)
-    crass (1.0.6)
+    concurrent-ruby (1.3.8)
+    crass (1.0.10)
     creole (0.5.0)
-    date (3.5.1)
-    erb (6.0.4)
+    date (3.7.0)
+    erb (6.1.0)
     expression_parser (0.9.0)
     gemojione (4.3.3)
       json
@@ -45,39 +45,40 @@ GEM
       mime-types (~> 3.4)
       rugged (~> 1.5)
     htmlentities (4.4.2)
-    i18n (1.14.8)
+    i18n (1.15.2)
       concurrent-ruby (~> 1.0)
-    json (2.19.5)
-    kramdown (2.5.2)
+    json (3.3.0)
+    kramdown (2.6.1)
       rexml (>= 3.4.4)
     kramdown-parser-gfm (1.1.0)
       kramdown (~> 2.0)
     logger (1.7.0)
-    loofah (2.25.1)
+    loofah (2.25.3)
       crass (~> 1.0.2)
-      nokogiri (>= 1.12.0)
-    mime-types (3.7.0)
+      nokogiri (>= 1.19.5)
+    mime-types (3.7.1)
       logger
       mime-types-data (~> 3.2025, >= 3.2025.0507)
-    mime-types-data (3.2026.0414)
+    mime-types-data (3.2026.1209)
     mini_portile2 (2.8.9)
-    multi_json (1.21.1)
-    mustache (1.1.2)
+    multi_json (1.21.2)
+    mustache (1.1.3)
     mustache-sinatra (2.0.0)
       mustache (~> 1.0)
     mustermann (3.1.1)
-    nokogiri (1.19.3)
+    nokogiri (1.19.7)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
-    octicons (19.25.0)
-    org-ruby (0.9.12)
-      rubypants (~> 0.2)
-    psych (5.3.1)
+    octicons (19.43.0)
+    org-ruby (0.10.1)
+      logger (>= 1.5)
+      rubypants (~> 0.7)
+    psych (5.5.4)
       date
       stringio
     racc (1.8.1)
-    rack (3.2.6)
-    rack-protection (4.2.1)
+    rack (3.2.9)
+    rack-protection (4.2.2)
       base64 (>= 0.1.0)
       logger (>= 1.6.0)
       rack (>= 3.0.0, < 4)
@@ -90,27 +91,27 @@ GEM
       erb
       psych (>= 4.0.0)
       tsort
-    rexml (3.4.4)
+    rexml (3.4.8)
     rouge (3.30.0)
-    rss (0.3.2)
+    rss (0.3.4)
       rexml
     rubypants (0.7.1)
-    rugged (1.9.0)
-    sinatra (4.2.1)
+    rugged (1.9.6)
+    sinatra (4.2.2)
       logger (>= 1.6.0)
       mustermann (~> 3.0)
       rack (>= 3.0.0, < 4)
-      rack-protection (= 4.2.1)
+      rack-protection (= 4.2.2)
       rack-session (>= 2.0.0, < 3)
       tilt (~> 2.0)
-    sinatra-contrib (4.2.1)
+    sinatra-contrib (4.2.2)
       multi_json (>= 0.0.2)
       mustermann (~> 3.0)
-      rack-protection (= 4.2.1)
-      sinatra (= 4.2.1)
+      rack-protection (= 4.2.2)
+      sinatra (= 4.2.2)
       tilt (~> 2.0)
-    sprockets (4.2.2)
-      concurrent-ruby (~> 1.0)
+    sprockets (4.4.1)
+      concurrent-ruby (~> 1.1)
       logger
       rack (>= 2.2.4, < 4)
     sprockets-helpers (1.4.0)
@@ -119,7 +120,7 @@ GEM
     therubyrhino (2.1.2)
       therubyrhino_jar (>= 1.7.4, < 1.7.9)
     therubyrhino_jar (1.7.8)
-    tilt (2.7.0)
+    tilt (2.10.0)
     tsort (0.2.0)
     twitter-text (1.14.7)
       unf (~> 0.1.0)
diff --git a/pkgs/by-name/go/gollum/gemset.nix b/pkgs/by-name/go/gollum/gemset.nix
index c7ecbe45f2af..0f79d98c0e35 100644
--- a/pkgs/by-name/go/gollum/gemset.nix
+++ b/pkgs/by-name/go/gollum/gemset.nix
@@ -34,20 +34,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1aymcakhzl83k77g2f2krz07bg1cbafbcd2ghvwr4lky3rz86mkb";
+      sha256 = "1qfi2ns3zwkgq616fc127xiqhan7g7m7gqpwriwcr34nds1vxwdj";
       type = "gem";
     };
-    version = "1.3.6";
+    version = "1.3.8";
   };
   crass = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pfl5c0pyqaparxaqxi6s4gfl21bdldwiawrc0aknyvflli60lfw";
+      sha256 = "1w86cc1ipz9hsdlrdba8pm4p1lqy0i8zqlq27bibqppdq96bfr92";
       type = "gem";
     };
-    version = "1.0.6";
+    version = "1.0.10";
   };
   creole = {
     groups = [ "default" ];
@@ -64,20 +64,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h0db8r2v5llxdbzkzyllkfniqw9gm092qn7cbaib73v9lw0c3bm";
+      sha256 = "1l6bg3xdf4dmn63rglci7rk0bb5pydcka4npjf7lr31hckqz2xl6";
       type = "gem";
     };
-    version = "3.5.1";
+    version = "3.7.0";
   };
   erb = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ncmbdjf2bwmk0jf5cxywns9zbxyfiy4h4p3pzi7yddyjhv81qrq";
+      sha256 = "0yq3a3ryyfcyy6mcvylsza7bjycfpd08z8dlkr8kckx8gndhdcr3";
       type = "gem";
     };
-    version = "6.0.4";
+    version = "6.1.0";
   };
   expression_parser = {
     groups = [ "default" ];
@@ -189,20 +189,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1994i044vdmzzkyr76g8rpl1fq1532wf0sb21xg5r1ilj5iphmr8";
+      sha256 = "1dfikmmd9dllirsfq0kjiyxpmlq0afkxm5sslsr97r9g85ifpy80";
       type = "gem";
     };
-    version = "1.14.8";
+    version = "1.15.2";
   };
   json = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n9ch455pnvl9vxs2f3j77bpdmxg5g3mn3vyr9wxa0a87raii2i1";
+      sha256 = "02ja1wra7mhdf703jlm6jy23yhpn6cd8v3cfirrgghyni3bmdkwl";
       type = "gem";
     };
-    version = "2.19.5";
+    version = "3.3.0";
   };
   kramdown = {
     dependencies = [ "rexml" ];
@@ -210,10 +210,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yh2gwpwhh0p4vc0aabzn0hb55av0wkcq3gh3w8zkdk69hh4598v";
+      sha256 = "0h962hnykygkqfj0bmf1wa8kmk6n81xfgp8qn6n5m1wwnrwk9vzv";
       type = "gem";
     };
-    version = "2.5.2";
+    version = "2.6.1";
   };
   kramdown-parser-gfm = {
     dependencies = [ "kramdown" ];
@@ -245,10 +245,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "011fdngxzr1p9dq2hxqz7qq1glj2g44xnhaadjqlf48cplywfdnl";
+      sha256 = "0p0qn2srqbak6x75qp2igv0bfcijb46m6q7m1pl7sancy3p18psl";
       type = "gem";
     };
-    version = "2.25.1";
+    version = "2.25.3";
   };
   mime-types = {
     dependencies = [
@@ -259,20 +259,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mjyxl7c0xzyqdqa8r45hqg7jcw2prp3hkp39mdf223g4hfgdsyw";
+      sha256 = "0r00b6c129g73885ri9kzxsppsjfiwdad75dqvr3z7y0gnc5m64v";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   mime-types-data = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k28j6ww8rf43r5i8278jvm2cq3pnzsvqm7yqpb4p93kadjlq726";
+      sha256 = "11c17mfsm8k2f2ssw8nxhzgfziszyh80hns9l7gbgrblvqkrgfj0";
       type = "gem";
     };
-    version = "3.2026.0414";
+    version = "3.2026.1209";
   };
   mini_portile2 = {
     groups = [ "default" ];
@@ -289,20 +289,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1040lr5y2phn7avdyam6zw6ikprlmk77biw3yhclsfwfh0qnl4p6";
+      sha256 = "13pabgwf4qd5qn4sl7ci15g5ql038n5z0psip9xabnsbypm32m94";
       type = "gem";
     };
-    version = "1.21.1";
+    version = "1.21.2";
   };
   mustache = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "003cyf76zmki1lnh55cvir7dkn0s70dm909dxn6sfk9m00s2886l";
+      sha256 = "1hlks2kkf3drbjb811cxyfp8f84rn9kjh9icms7idbz42ymgxgbm";
       type = "gem";
     };
-    version = "1.1.2";
+    version = "1.1.3";
   };
   mustache-sinatra = {
     dependencies = [ "mustache" ];
@@ -334,31 +334,34 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s30b7h7qpyim30m8060xs415mbr3ci7i5hdg09chh1aqfx2qcbq";
+      sha256 = "1f4jz6yhzj7i8gl2zif4pld2plxalkf6pcbp4y3qzcacql3lbsdb";
       type = "gem";
     };
-    version = "1.19.3";
+    version = "1.19.7";
   };
   octicons = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n60z2nnpp1zn3rk6na67rp2v7ihk00sr28j837qbwgakqaza76j";
+      sha256 = "1l7n6m6dzdynyzl4wwq38gaxwa216ljxassaip4ldrg07f2w2isg";
       type = "gem";
     };
-    version = "19.25.0";
+    version = "19.43.0";
   };
   org-ruby = {
-    dependencies = [ "rubypants" ];
+    dependencies = [
+      "logger"
+      "rubypants"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x69s7aysfiwlcpd9hkvksfyld34d8kxr62adb59vjvh8hxfrjwk";
+      sha256 = "0jnccdfmwhbf6rqdh82adcdclb2j6vfrq54ihyk4rl7ln8nz364b";
       type = "gem";
     };
-    version = "0.9.12";
+    version = "0.10.1";
   };
   psych = {
     dependencies = [
@@ -369,10 +372,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x0r3gc66abv8i4dw0x0370b5hrshjfp6kpp7wbp178cy775fypb";
+      sha256 = "158cbffbxplvz8139c9291aldfphxgskmdvipi87jsmh92s00wcz";
       type = "gem";
     };
-    version = "5.3.1";
+    version = "5.5.4";
   };
   racc = {
     groups = [ "default" ];
@@ -389,10 +392,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hhjy9gcp52dzij05gmidqac8g28ski5xm67prwmdqmjfcgqxmsy";
+      sha256 = "1k0d8vpg160wjnp344wyn3jp70c8paz3nhglrzninihciz8c2dc2";
       type = "gem";
     };
-    version = "3.2.6";
+    version = "3.2.9";
   };
   rack-protection = {
     dependencies = [
@@ -404,10 +407,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b4bamcbpk29i7jvly3i7ayfj69yc1g03gm4s7jgamccvx12hvng";
+      sha256 = "16as0s0hg7a7mhrcv4dpavawxwdiidbcwlj4ai0l0b26mr6pcx8f";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   rack-session = {
     dependencies = [
@@ -464,10 +467,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hninnbvqd2pn40h863lbrn9p11gvdxp928izkag5ysx8b1s5q0r";
+      sha256 = "1vnm59i71nkf1gji0yrnw5f44ky0vw59qf4dr27bdlh391b3b85y";
       type = "gem";
     };
-    version = "3.4.4";
+    version = "3.4.8";
   };
   rouge = {
     groups = [ "default" ];
@@ -485,10 +488,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yhya0dfd3ghy70amzd15ssh7y81jhblnzx01fhcscnq69nl9l1v";
+      sha256 = "1b0gcnz8mlbri50qviqah311b33ndhyh5sfcyp4k78d0xli8dpcg";
       type = "gem";
     };
-    version = "0.3.2";
+    version = "0.3.4";
   };
   rubypants = {
     groups = [ "default" ];
@@ -505,10 +508,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b7gcf6pxg4x607bica68dbz22b4kch33yi0ils6x3c8ql9akakz";
+      sha256 = "1iyk4gz5jyipj47mhxjcbm3szmm81cl0w18d2gv1kpqwwm855r66";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "1.9.6";
   };
   sinatra = {
     dependencies = [
@@ -523,10 +526,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "103h6wjpcqp3i034hi44za2v365yz7qk9s5df8lmasq43nqvkbmp";
+      sha256 = "0bylk92avw7pn2vkmiichv8p0a1zaflrgmd0dynxfrgb033663is";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   sinatra-contrib = {
     dependencies = [
@@ -540,10 +543,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jkbsaika8pr9bc90ag3wqrhbgiy7h5a93k11j8sls6j8k4r3l0h";
+      sha256 = "080nrafdpv8fgyagwia6cvdlbak3vvfd02b6rb7n7qs76vxrqqix";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   sprockets = {
     dependencies = [
@@ -555,10 +558,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1car3fpzhn1l06x2zmanz2l4bj346mv3jcgpcd3p1262y54ml7kn";
+      sha256 = "1171z5fzrhwsyd32ikj8bq6acrk8c7yg1zmyg9fdw5h9mpnnbmpv";
       type = "gem";
     };
-    version = "4.2.2";
+    version = "4.4.1";
   };
   sprockets-helpers = {
     dependencies = [ "sprockets" ];
@@ -607,10 +610,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cvaikq1dcbfl008i16c1pi1gmdax7vfkvmhch64jdkakyk9nnqd";
+      sha256 = "1xx4pdlf8yqjaffwh465hg9q56a9093ibiyi0l5cgqg7jghk5j5q";
       type = "gem";
     };
-    version = "2.7.0";
+    version = "2.10.0";
   };
   tsort = {
     groups = [ "default" ];
