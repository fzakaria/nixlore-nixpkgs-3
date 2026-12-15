From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jazzy: 0.15.3 -> 0.15.5
Date: Tue, 15 Dec 2026 06:07:37 +0000
Message-ID: <602650.patch.74d5fb195a2e@nixpkgs.nixlore.dev>
In-Reply-To: <602650@nixpkgs.nixlore.dev>
References: <602650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602650/commits/74d5fb195a2ef852d99f038602f81ec8e4574035
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/realm/jazzy/releases/tag/v0.15.5
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/ja/jazzy/Gemfile.lock |  86 +++++++++---------
 pkgs/by-name/ja/jazzy/gemset.nix   | 141 ++++++++++++++---------------
 2 files changed, 109 insertions(+), 118 deletions(-)

diff --git a/pkgs/by-name/ja/jazzy/Gemfile.lock b/pkgs/by-name/ja/jazzy/Gemfile.lock
index 9a7af1a2f21b..537aa1238afc 100644
--- a/pkgs/by-name/ja/jazzy/Gemfile.lock
+++ b/pkgs/by-name/ja/jazzy/Gemfile.lock
@@ -1,36 +1,33 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    CFPropertyList (3.0.7)
-      base64
-      nkf
-      rexml
-    activesupport (7.2.2.1)
+    CFPropertyList (3.0.8)
+    activesupport (7.2.4)
       base64
       benchmark (>= 0.3)
       bigdecimal
       concurrent-ruby (~> 1.0, >= 1.3.1)
-      connection_pool (>= 2.2.5)
+      connection_pool (>= 2.2.5, < 3)
       drb
       i18n (>= 1.6, < 2)
       logger (>= 1.4.2)
-      minitest (>= 5.1)
+      minitest (>= 5.1, < 6)
       securerandom (>= 0.3)
       tzinfo (~> 2.0, >= 2.0.5)
-    addressable (2.8.7)
-      public_suffix (>= 2.0.2, < 7.0)
+    addressable (2.10.0)
+      public_suffix (>= 2.0.2, < 8.0)
     algoliasearch (1.27.5)
       httpclient (~> 2.8, >= 2.8.3)
       json (>= 1.5.1)
     atomos (0.1.3)
-    base64 (0.2.0)
-    benchmark (0.4.0)
-    bigdecimal (3.1.9)
+    base64 (0.3.0)
+    benchmark (0.5.0)
+    bigdecimal (4.1.4)
     claide (1.1.0)
-    cocoapods (1.16.2)
+    cocoapods (1.17.0)
       addressable (~> 2.8)
       claide (>= 1.0.2, < 2.0)
-      cocoapods-core (= 1.16.2)
+      cocoapods-core (= 1.17.0)
       cocoapods-deintegrate (>= 1.0.3, < 2.0)
       cocoapods-downloader (>= 2.1, < 3.0)
       cocoapods-plugins (>= 1.0.0, < 2.0)
@@ -38,14 +35,13 @@ GEM
       cocoapods-trunk (>= 1.6.0, < 2.0)
       cocoapods-try (>= 1.1.0, < 2.0)
       colored2 (~> 3.1)
-      escape (~> 0.0.4)
       fourflusher (>= 2.3.0, < 3.0)
       gh_inspector (~> 1.0)
       molinillo (~> 0.8.0)
       nap (~> 1.0)
-      ruby-macho (>= 2.3.0, < 3.0)
-      xcodeproj (>= 1.27.0, < 2.0)
-    cocoapods-core (1.16.2)
+      ruby-macho (~> 4.1.0)
+      xcodeproj (>= 1.28.1, < 2.0)
+    cocoapods-core (1.17.0)
       activesupport (>= 5.0, < 8)
       addressable (~> 2.8)
       algoliasearch (~> 1.0)
@@ -65,65 +61,69 @@ GEM
       netrc (~> 0.11)
     cocoapods-try (1.2.0)
     colored2 (3.1.2)
-    concurrent-ruby (1.3.5)
-    connection_pool (2.5.0)
-    drb (2.2.1)
-    escape (0.0.4)
-    ethon (0.16.0)
+    concurrent-ruby (1.3.8)
+    connection_pool (2.5.5)
+    drb (2.3.0)
+    ethon (0.19.2)
       ffi (>= 1.15.0)
-    ffi (1.17.1)
+      logger
+    ffi (1.17.4)
     fourflusher (2.3.1)
     fuzzy_match (2.0.4)
     gh_inspector (1.1.3)
-    httpclient (2.9.0)
+    httpclient (2.11.0)
       mutex_m
-    i18n (1.14.7)
+    i18n (1.15.2)
       concurrent-ruby (~> 1.0)
-    jazzy (0.15.3)
+    jazzy (0.15.5)
+      activesupport (>= 5.0, < 8)
       cocoapods (~> 1.5)
+      logger
       mustache (~> 1.1)
       open4 (~> 1.3)
       redcarpet (~> 3.4)
       rexml (>= 3.2.7, < 4.0)
       rouge (>= 2.0.6, < 5.0)
       sassc (~> 2.1)
-      sqlite3 (~> 1.3)
+      sqlite3 (>= 1.3, < 3.0)
       xcinvoke (~> 0.3.0)
-    json (2.10.2)
+    json (3.3.0)
     liferaft (0.0.6)
-    logger (1.6.6)
-    mini_portile2 (2.8.8)
-    minitest (5.25.5)
+    logger (1.7.0)
+    mini_portile2 (2.8.9)
+    minitest (5.27.0)
     molinillo (0.8.0)
-    mustache (1.1.1)
+    mustache (1.1.3)
     mutex_m (0.3.0)
     nanaimo (0.4.0)
-    nap (1.1.0)
+    nap (1.2.0)
     netrc (0.11.0)
-    nkf (0.2.0)
+    nkf (0.3.0)
     open4 (1.3.4)
     public_suffix (4.0.7)
     redcarpet (3.6.1)
-    rexml (3.4.1)
-    rouge (4.5.1)
-    ruby-macho (2.5.1)
+    rexml (3.4.8)
+    rouge (4.7.0)
+    ruby-macho (4.1.0)
     sassc (2.4.0)
       ffi (~> 1.9)
     securerandom (0.4.1)
-    sqlite3 (1.7.3)
+    sqlite3 (2.10.2)
       mini_portile2 (~> 2.8.0)
-    typhoeus (1.4.1)
-      ethon (>= 0.9.0)
+    typhoeus (1.8.0)
+      ethon (>= 0.19.2, < 0.20.0)
     tzinfo (2.0.6)
       concurrent-ruby (~> 1.0)
     xcinvoke (0.3.0)
       liferaft (~> 0.0.6)
-    xcodeproj (1.27.0)
+    xcodeproj (1.28.1)
       CFPropertyList (>= 2.3.3, < 4.0)
       atomos (~> 0.1.3)
+      base64
       claide (>= 1.0.2, < 2.0)
       colored2 (~> 3.1)
       nanaimo (~> 0.4.0)
+      nkf
       rexml (>= 3.3.6, < 4.0)
 
 PLATFORMS
@@ -133,4 +133,4 @@ DEPENDENCIES
   jazzy
 
 BUNDLED WITH
-   2.6.2
+   2.7.2
diff --git a/pkgs/by-name/ja/jazzy/gemset.nix b/pkgs/by-name/ja/jazzy/gemset.nix
index ca2158e579fe..75e00723ac29 100644
--- a/pkgs/by-name/ja/jazzy/gemset.nix
+++ b/pkgs/by-name/ja/jazzy/gemset.nix
@@ -17,10 +17,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xa7hr4gp2p86ly6n1j2skyx8pfg6yi621kmnh7zhxr9m7wcnaw4";
+      sha256 = "120779q3mlqqranfr3nzvnh2bk4sb36yv1kvlvdpa5hi3srjfw5r";
       type = "gem";
     };
-    version = "7.2.2.1";
+    version = "7.2.4";
   };
   addressable = {
     dependencies = [ "public_suffix" ];
@@ -28,10 +28,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
+      sha256 = "0qnyv445xndwiks86azzq22pih1b3nlx5q6nbbb1vw5d070bj4sy";
       type = "gem";
     };
-    version = "2.8.7";
+    version = "2.10.0";
   };
   algoliasearch = {
     dependencies = [
@@ -62,45 +62,40 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01qml0yilb9basf7is2614skjp8384h2pycfx86cr8023arfj98g";
+      sha256 = "0yx9yn47a8lkfcjmigk79fykxvr80r4m1i35q82sxzynpbm7lcr7";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.3.0";
   };
   benchmark = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jl71qcgamm96dzyqk695j24qszhcc7liw74qc83fpjljp2gh4hg";
+      sha256 = "0v1337j39w1z7x9zs4q7ag0nfv4vs4xlsjx2la0wpv8s6hig2pa6";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.5.0";
   };
   bigdecimal = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k6qzammv9r6b2cw3siasaik18i6wjc5m0gw5nfdc6jj64h79z1g";
+      sha256 = "14z5ral6jibpj9vpwrgbxjji5j7q3iw1imh0hk301lzpq76j6svq";
       type = "gem";
     };
-    version = "3.1.9";
+    version = "4.1.4";
   };
   CFPropertyList = {
-    dependencies = [
-      "base64"
-      "nkf"
-      "rexml"
-    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k1w5i4lb1z941m7ds858nly33f3iv12wvr1zav5x3fa99hj2my4";
+      sha256 = "0qa226xndfs9r6c7qj7zs6yhzrcbmicvvxsjn9x3svakh3cx169c";
       type = "gem";
     };
-    version = "3.0.7";
+    version = "3.0.8";
   };
   claide = {
     groups = [ "default" ];
@@ -124,7 +119,6 @@
       "cocoapods-trunk"
       "cocoapods-try"
       "colored2"
-      "escape"
       "fourflusher"
       "gh_inspector"
       "molinillo"
@@ -136,10 +130,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0phyvpx78jlrpvldbxjmzq92mfx6l66va2fz2s5xpwrdydhciw8g";
+      sha256 = "1bw4ybyppcjx2ifkhpzrmh526db9c5dlh9nkdl7dc01vmh8nzkys";
       type = "gem";
     };
-    version = "1.16.2";
+    version = "1.17.0";
   };
   cocoapods-core = {
     dependencies = [
@@ -157,10 +151,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ay1dwjg79rfa6mbfyy96in0k364dgn7s8ps6v7n07k9432bbcab";
+      sha256 = "0nxgbm2hyg5fwb410q1wy4bi45yrr8apmmrnaa9lh6xb6vfx1qx9";
       type = "gem";
     };
-    version = "1.16.2";
+    version = "1.17.0";
   };
   cocoapods-deintegrate = {
     groups = [ "default" ];
@@ -242,61 +236,54 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
+      sha256 = "1qfi2ns3zwkgq616fc127xiqhan7g7m7gqpwriwcr34nds1vxwdj";
       type = "gem";
     };
-    version = "1.3.5";
+    version = "1.3.8";
   };
   connection_pool = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z7bag6zb2vwi7wp2bkdkmk7swkj6zfnbsnc949qq0wfsgw94fr3";
+      sha256 = "1b8nlxr5z843ii7hfk6igpr5acw3k2ih9yjrgkyz2gbmallgjkz5";
       type = "gem";
     };
-    version = "2.5.0";
+    version = "2.5.5";
   };
   drb = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h5kbj9hvg5hb3c7l425zpds0vb42phvln2knab8nmazg2zp5m79";
-      type = "gem";
-    };
-    version = "2.2.1";
-  };
-  escape = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0sa1xkfc9jvkwyw1jbz3jhkq0ms1zrvswi6mmfiwcisg5fp497z4";
+      sha256 = "06315ss5q40233kalvl1hphah4ajvi8w1k63k4ag8fppls350mpr";
       type = "gem";
     };
-    version = "0.0.4";
+    version = "2.3.0";
   };
   ethon = {
-    dependencies = [ "ffi" ];
+    dependencies = [
+      "ffi"
+      "logger"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17ix0mijpsy3y0c6ywrk5ibarmvqzjsirjyprpsy3hwax8fdm85v";
+      sha256 = "1cp7dnp9bxa2jvajdqzjklhld63h77l70hk53n51w8p6s2v1fmw0";
       type = "gem";
     };
-    version = "0.16.0";
+    version = "0.19.2";
   };
   ffi = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fgwn1grxf4zxmyqmb9i4z2hr111585n9jnk17y6y7hhs7dv1xi6";
+      sha256 = "1kqasqvy8d7r09ri4n6bkdwbk63j7afd9ilsw34nzlgh0qp69ldw";
       type = "gem";
     };
-    version = "1.17.1";
+    version = "1.17.4";
   };
   fourflusher = {
     groups = [ "default" ];
@@ -334,10 +321,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j4qwj1nv66v3n9s4xqf64x2galvjm630bwa5xngicllwic5jr2b";
+      sha256 = "12gaajypppvd98nfnkgh5a88agn0kns6sm1jd68z2598za9xpfly";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.11.0";
   };
   i18n = {
     dependencies = [ "concurrent-ruby" ];
@@ -345,14 +332,16 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03sx3ahz1v5kbqjwxj48msw3maplpp2iyzs22l4jrzrqh4zmgfnf";
+      sha256 = "1dfikmmd9dllirsfq0kjiyxpmlq0afkxm5sslsr97r9g85ifpy80";
       type = "gem";
     };
-    version = "1.14.7";
+    version = "1.15.2";
   };
   jazzy = {
     dependencies = [
+      "activesupport"
       "cocoapods"
+      "logger"
       "mustache"
       "open4"
       "redcarpet"
@@ -366,20 +355,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rv6fy1g1iy4aaq421mxcfqwsry0ca5z3cs0ds8aklfrbw008mpm";
+      sha256 = "1mq473sjk61fvfkqn7ggiqf2jgdzl8s01pcdrpp27860w6k7mnav";
       type = "gem";
     };
-    version = "0.15.3";
+    version = "0.15.5";
   };
   json = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01lbdaizhkxmrw4y8j3wpvsryvnvzmg0pfs56c52laq2jgdfmq1l";
+      sha256 = "02ja1wra7mhdf703jlm6jy23yhpn6cd8v3cfirrgghyni3bmdkwl";
       type = "gem";
     };
-    version = "2.10.2";
+    version = "3.3.0";
   };
   liferaft = {
     groups = [ "default" ];
@@ -396,30 +385,30 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05s008w9vy7is3njblmavrbdzyrwwc1fsziffdr58w9pwqj8sqfx";
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
       type = "gem";
     };
-    version = "1.6.6";
+    version = "1.7.0";
   };
   mini_portile2 = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
+      sha256 = "12f2830x7pq3kj0v8nz0zjvaw02sv01bqs1zwdrc04704kwcgmqc";
       type = "gem";
     };
-    version = "2.8.8";
+    version = "2.8.9";
   };
   minitest = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mn7q9yzrwinvfvkyjiz548a4rmcwbmz2fn9nyzh4j1snin6q6rr";
+      sha256 = "1mbpz92ml19rcxxfjrj91gmkif9khb1xpzyw38f81rvglgw1ffrd";
       type = "gem";
     };
-    version = "5.25.5";
+    version = "5.27.0";
   };
   molinillo = {
     groups = [ "default" ];
@@ -436,10 +425,10 @@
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
   mutex_m = {
     groups = [ "default" ];
@@ -466,10 +455,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xm5xssxk5s03wjarpipfm39qmgxsalb46v1prsis14x1xk935ll";
+      sha256 = "0l9hjl0k8lgvgs3pvp06kif7946f006mfwdl02kdr7jhwl6zvd7x";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.2.0";
   };
   netrc = {
     groups = [ "default" ];
@@ -486,10 +475,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09piyp2pd74klb9wcn0zw4mb5l0k9wzwppxggxi1yi95l2ym3hgv";
+      sha256 = "15c8b3ipdwagcfpky90w98wnl1s6cla6bxihb6vjgdrqpaz8syim";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.3.0";
   };
   open4 = {
     groups = [ "default" ];
@@ -526,30 +515,30 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      sha256 = "1vnm59i71nkf1gji0yrnw5f44ky0vw59qf4dr27bdlh391b3b85y";
       type = "gem";
     };
-    version = "3.4.1";
+    version = "3.4.8";
   };
   rouge = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pchwrkr0994v7mh054lcp0na3bk3mj2sk0dc33bn6bhxrnirj1a";
+      sha256 = "0fd77qcz603mli4lyi97cjzkv02hsfk60m495qv5qcn02mkqk9fv";
       type = "gem";
     };
-    version = "4.5.1";
+    version = "4.7.0";
   };
   ruby-macho = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jgmhj4srl7cck1ipbjys6q4klcs473gq90bm59baw4j1wpfaxch";
+      sha256 = "0859xi0shidwb9cfbczxsk8qrbi3qkmkp9xzyca1xzp0gmzv7ni3";
       type = "gem";
     };
-    version = "2.5.1";
+    version = "4.1.0";
   };
   sassc = {
     dependencies = [ "ffi" ];
@@ -578,10 +567,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "073hd24qwx9j26cqbk0jma0kiajjv9fb8swv9rnz8j4mf0ygcxzs";
+      sha256 = "0r39asq48zjcvmh4lgac75zlxvyh9fgar25076gs9y476b6nispi";
       type = "gem";
     };
-    version = "1.7.3";
+    version = "2.10.2";
   };
   typhoeus = {
     dependencies = [ "ethon" ];
@@ -589,10 +578,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z7gamf6s83wy0yqms3bi4srirn3fc0lc7n65lqanidxcj1xn5qw";
+      sha256 = "08dl51mb7csmbr46s3xbqm961kpk9k177xhs3453bhwbj03xd5n1";
       type = "gem";
     };
-    version = "1.4.1";
+    version = "1.8.0";
   };
   tzinfo = {
     dependencies = [ "concurrent-ruby" ];
@@ -620,18 +609,20 @@
     dependencies = [
       "CFPropertyList"
       "atomos"
+      "base64"
       "claide"
       "colored2"
       "nanaimo"
+      "nkf"
       "rexml"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lslz1kfb8jnd1ilgg02qx0p0y6yiq8wwk84mgg2ghh58lxsgiwc";
+      sha256 = "1p6dnpjqf50klc4br8121q2qdk01xzb8kb17r8bri7bk007nf4kg";
       type = "gem";
     };
-    version = "1.27.0";
+    version = "1.28.1";
   };
 }
