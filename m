From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] schleuder: 4.0.3 -> 5.0.0
Date: Wed, 03 Jun 2026 06:03:50 +0000
Message-ID: <527421.patch.565e558b9753@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/565e558b9753de2580b08bd79fd467985dcceee5
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260603060350.31ewpLh-B1FZ8baSm-d08xRwxPHDO5mtfmbrbLFJaI8@z>

Fixes startup on Ruby >= 3.4: thor 0.20.3 references
DidYouMean::SPELL_CHECKERS, which no longer exists. Schleuder 5.0
depends on thor ~> 1.3.

Changelog: https://0xacab.org/schleuder/schleuder/blob/main/CHANGELOG.md
---
 pkgs/by-name/sc/schleuder/Gemfile      |   5 +-
 pkgs/by-name/sc/schleuder/Gemfile.lock | 183 ++++++---
 pkgs/by-name/sc/schleuder/gemset.nix   | 516 ++++++++++++++-----------
 3 files changed, 426 insertions(+), 278 deletions(-)

diff --git a/pkgs/by-name/sc/schleuder/Gemfile b/pkgs/by-name/sc/schleuder/Gemfile
index 41360b7292a8..1ae5b6a444c6 100644
--- a/pkgs/by-name/sc/schleuder/Gemfile
+++ b/pkgs/by-name/sc/schleuder/Gemfile
@@ -1,4 +1,5 @@
 source 'https://rubygems.org' do
-  gem 'schleuder'
-  gem 'net-smtp'
+  gem 'schleuder', '~> 5.0'
+  # no longer a default gem since Ruby 3.4, but required by schleuder
+  gem 'syslog'
 end
diff --git a/pkgs/by-name/sc/schleuder/Gemfile.lock b/pkgs/by-name/sc/schleuder/Gemfile.lock
index 2d2abbd04f64..380bf22a98e4 100644
--- a/pkgs/by-name/sc/schleuder/Gemfile.lock
+++ b/pkgs/by-name/sc/schleuder/Gemfile.lock
@@ -4,88 +4,161 @@ GEM
 GEM
   remote: https://rubygems.org/
   specs:
-    activemodel (6.1.7.7)
-      activesupport (= 6.1.7.7)
-    activerecord (6.1.7.7)
-      activemodel (= 6.1.7.7)
-      activesupport (= 6.1.7.7)
-    activesupport (6.1.7.7)
-      concurrent-ruby (~> 1.0, >= 1.0.2)
+    activemodel (7.2.4)
+      activesupport (= 7.2.4)
+    activerecord (7.2.4)
+      activemodel (= 7.2.4)
+      activesupport (= 7.2.4)
+      timeout (>= 0.4.0)
+    activesupport (7.2.4)
+      base64
+      benchmark (>= 0.3)
+      bigdecimal
+      concurrent-ruby (~> 1.0, >= 1.3.1)
+      connection_pool (>= 2.2.5, < 3)
+      drb
       i18n (>= 1.6, < 2)
-      minitest (>= 5.1)
-      tzinfo (~> 2.0)
-      zeitwerk (~> 2.3)
-    bcrypt (3.1.20)
+      logger (>= 1.4.2)
+      minitest (>= 5.1, < 6)
+      securerandom (>= 0.3)
+      tzinfo (~> 2.0, >= 2.0.5)
+    base64 (0.3.0)
+    bcrypt (3.1.22)
+    benchmark (0.5.0)
+    bigdecimal (4.1.4)
     charlock_holmes (0.7.9)
-    concurrent-ruby (1.3.1)
+    concurrent-ruby (1.3.8)
+    connection_pool (2.5.5)
     daemons (1.4.1)
+    date (3.7.1)
+    drb (2.3.0)
+    ethon (0.19.2)
+      ffi (>= 1.15.0)
+      logger
     eventmachine (1.2.7)
-    gpgme (2.0.26)
+    ffi (1.17.4)
+    gpgme (2.1.2)
       mini_portile2 (~> 2.7)
-    i18n (1.14.5)
+    i18n (1.15.2)
       concurrent-ruby (~> 1.0)
-    mail (2.7.1)
+    logger (1.7.0)
+    mail (2.8.1)
       mini_mime (>= 0.1.1)
-    mail-gpg (0.4.4)
-      gpgme (~> 2.0, >= 2.0.2)
-      mail (~> 2.5, >= 2.5.3)
+      net-imap
+      net-pop
+      net-smtp
     mini_mime (1.1.5)
-    mini_portile2 (2.8.6)
-    minitest (5.23.1)
-    multi_json (1.15.0)
-    mustermann (2.0.2)
-      ruby2_keywords (~> 0.0.1)
-    net-protocol (0.2.2)
+    mini_portile2 (2.8.9)
+    minitest (5.27.0)
+    multi_json (1.21.2)
+    mustermann (3.1.1)
+    net-imap (0.7.0)
+      date
+      net-protocol
+    net-pop (0.1.2)
+      net-protocol
+    net-protocol (0.4.0)
       timeout
-    net-smtp (0.5.0)
+    net-smtp (0.3.4)
       net-protocol
-    rack (2.2.9)
-    rack-protection (2.2.4)
-      rack
-    rake (13.2.1)
-    ruby2_keywords (0.0.5)
-    schleuder (4.0.3)
-      activerecord (~> 6.1.3)
+    rack (2.2.26)
+    rack-protection (3.1.0)
+      rack (~> 2.2, >= 2.2.4)
+    rake (13.4.2)
+    schleuder (5.0.0)
+      activerecord (~> 7.1)
       bcrypt (~> 3.1.2)
       charlock_holmes (~> 0.7.6)
       gpgme (~> 2.0, >= 2.0.19)
-      mail (~> 2.7.1)
-      mail-gpg (~> 0.3)
+      mail (~> 2.8.1)
+      net-smtp (~> 0.3.1)
       rake (>= 10.5.0)
-      sinatra (~> 2)
-      sinatra-contrib (~> 2)
-      sqlite3 (~> 1.4.2)
+      sinatra (~> 3.1.0)
+      sinatra-contrib (~> 3.1.0)
+      sqlite3 (~> 1.6.0)
       thin (~> 1)
-      thor (~> 0)
-    sinatra (2.2.4)
-      mustermann (~> 2.0)
-      rack (~> 2.2)
-      rack-protection (= 2.2.4)
+      thor (~> 1.3)
+      typhoeus (~> 1.4)
+    securerandom (0.4.1)
+    sinatra (3.1.0)
+      mustermann (~> 3.0)
+      rack (~> 2.2, >= 2.2.4)
+      rack-protection (= 3.1.0)
       tilt (~> 2.0)
-    sinatra-contrib (2.2.4)
+    sinatra-contrib (3.1.0)
       multi_json
-      mustermann (~> 2.0)
-      rack-protection (= 2.2.4)
-      sinatra (= 2.2.4)
+      mustermann (~> 3.0)
+      rack-protection (= 3.1.0)
+      sinatra (= 3.1.0)
       tilt (~> 2.0)
-    sqlite3 (1.4.4)
+    sqlite3 (1.6.9)
+      mini_portile2 (~> 2.8.0)
+    syslog (0.4.0)
+      logger
     thin (1.8.2)
       daemons (~> 1.0, >= 1.0.9)
       eventmachine (~> 1.0, >= 1.0.4)
       rack (>= 1, < 3)
-    thor (0.20.3)
-    tilt (2.3.0)
-    timeout (0.4.1)
+    thor (1.5.0)
+    tilt (2.10.0)
+    timeout (0.6.1)
+    typhoeus (1.8.0)
+      ethon (>= 0.19.2, < 0.20.0)
     tzinfo (2.0.6)
       concurrent-ruby (~> 1.0)
-    zeitwerk (2.6.15)
 
 PLATFORMS
-  x86_64-linux
+  ruby
 
 DEPENDENCIES
-  net-smtp!
-  schleuder!
+  schleuder (~> 5.0)!
+  syslog!
+
+CHECKSUMS
+  activemodel (7.2.4) sha256=c6a2f2290fdf8728b596fba1fc528e65852c6e015ccc385ddf0f93c455588773
+  activerecord (7.2.4) sha256=b3549deb6a4c469e0cb652194cf566b6010f1f1796404b4213d8b47469d411e5
+  activesupport (7.2.4) sha256=b97027b31e111675dba67b86edcd589acc25a0dddf8eecacca18d33a703a0788
+  base64 (0.3.0) sha256=27337aeabad6ffae05c265c450490628ef3ebd4b67be58257393227588f5a97b
+  bcrypt (3.1.22) sha256=1f0072e88c2d705d94aff7f2c5cb02eb3f1ec4b8368671e19112527489f29032
+  benchmark (0.5.0) sha256=465df122341aedcb81a2a24b4d3bd19b6c67c1530713fd533f3ff034e419236c
+  bigdecimal (4.1.4) sha256=786b23cdc1f7d300c68400d618781cf8c812a5eceb657e7792774569a8cae593
+  charlock_holmes (0.7.9) sha256=b49e8a11ce1921e2c5b65511bb864ae51720ce9bd1c336ccf0e89e6c8ae62db0
+  concurrent-ruby (1.3.8) sha256=b2f1be836e968ccc78ccfce277ea79c72a88633f22306782c16ff23fb415d1e1
+  connection_pool (2.5.5) sha256=e54ff92855753df1fd7c59fa04a398833355f27dd14c074f8c83a05f72a716ad
+  daemons (1.4.1) sha256=8fc76d76faec669feb5e455d72f35bd4c46dc6735e28c420afb822fac1fa9a1d
+  date (3.7.1) sha256=43ee12d968755d823e88b146f226e4d82895988d213aeb3bba7b2583b5e9ded7
+  drb (2.3.0) sha256=f9565086a6f73af41499c3ccc051dc5211a8e085816eaae61802105cb42e6118
+  ethon (0.19.2) sha256=805717b6d0e6221e8a1d654270e839709846219df2e326d59642f595ae6de7b2
+  eventmachine (1.2.7) sha256=994016e42aa041477ba9cff45cbe50de2047f25dd418eba003e84f0d16560972
+  ffi (1.17.4) sha256=bcd1642e06f0d16fc9e09ac6d49c3a7298b9789bcb58127302f934e437d60acf
+  gpgme (2.1.2) sha256=983123f83110bb68bb45ce8a5e7836129dcc3c9acb011b8b0fb366e752f63790
+  i18n (1.15.2) sha256=00f9eb62412fe593b2a65a97daa75300d37abb8f7202ec748e94b6d46a9dd1b5
+  logger (1.7.0) sha256=196edec7cc44b66cfb40f9755ce11b392f21f7967696af15d274dde7edff0203
+  mail (2.8.1) sha256=ec3b9fadcf2b3755c78785cb17bc9a0ca9ee9857108a64b6f5cfc9c0b5bfc9ad
+  mini_mime (1.1.5) sha256=8681b7e2e4215f2a159f9400b5816d85e9d8c6c6b491e96a12797e798f8bccef
+  mini_portile2 (2.8.9) sha256=0cd7c7f824e010c072e33f68bc02d85a00aeb6fce05bb4819c03dfd3c140c289
+  minitest (5.27.0) sha256=2d3b17f8a36fe7801c1adcffdbc38233b938eb0b4966e97a6739055a45fa77d5
+  multi_json (1.21.2) sha256=245531eaf54bdba57aba515ff08b4503505c5e09911daa89c5a561e2f85bea8e
+  mustermann (3.1.1) sha256=4c6170c7234d5499c345562ba7c7dfe73e1754286dcc1abb053064d66a127198
+  net-imap (0.7.0) sha256=9ae3951a7a293678b7270496024354c8aae77e1040a2bc78f7245439fe35c5f7
+  net-pop (0.1.2) sha256=848b4e982013c15b2f0382792268763b748cce91c9e91e36b0f27ed26420dff3
+  net-protocol (0.4.0) sha256=f9f90c8c6f64794a45160bf422177a336db12809de3beeeaa26b88fcd2e8c853
+  net-smtp (0.3.4) sha256=3dd445186f3d6dd8c2559850eb5dafdc6c1c0a85195489a874338908e9c59143
+  rack (2.2.26) sha256=a0106d3ffa60a7c260ab5c6877d2c07f735c6d281a310335f027dc454c2fc2db
+  rack-protection (3.1.0) sha256=f9bc997fa87ab5fe3eb5d9d00e2a6222df3f9b8e6e9d610909ea3fc6203a5f77
+  rake (13.4.2) sha256=cb825b2bd5f1f8e91ca37bddb4b9aaf345551b4731da62949be002fa89283701
+  schleuder (5.0.0) sha256=b0c3a9630e19cac27dad381e0019a668f8222c7c8b342bfab673d7ed49649aa0
+  securerandom (0.4.1) sha256=cc5193d414a4341b6e225f0cb4446aceca8e50d5e1888743fac16987638ea0b1
+  sinatra (3.1.0) sha256=e89e7352a9e5cacf89d52ad4e47acc4e25b5cda7b87747a3ad01eaeb2d0ba400
+  sinatra-contrib (3.1.0) sha256=3c3c50b531cf156016997cb4c5d8466de381c0019c6d45ccaf5a2e004229b8b6
+  sqlite3 (1.6.9) sha256=55a191656316de5bdbec28291ca2f45e8e41f804b3cc592faa318c4f69f93922
+  syslog (0.4.0) sha256=c4c38ae982fe72903ec41094b5e5f2dcbbc66f510d0225c9702e5e980d827472
+  thin (1.8.2) sha256=1c55251aba5bee7cf6936ea18b048f4d3c74ef810aa5e6906cf6edff0df6e121
+  thor (1.5.0) sha256=e3a9e55fe857e44859ce104a84675ab6e8cd59c650a49106a05f55f136425e73
+  tilt (2.10.0) sha256=b8c832e193e7e1c70a05d1c7154702499982d383c510c89d53127be468bba4f7
+  timeout (0.6.1) sha256=78f57368a7e7bbadec56971f78a3f5ecbcfb59b7fcbb0a3ed6ddc08a5094accb
+  typhoeus (1.8.0) sha256=c196d607908bc3350a191af673c24cf3ce6052c5ab0f6d485e55b3b36a28b421
+  tzinfo (2.0.6) sha256=8daf828cc77bcf7d63b0e3bdb6caa47e2272dcfaf4fbfe46f8c3a9df087a829b
 
 BUNDLED WITH
-   2.5.9
+  4.0.20
diff --git a/pkgs/by-name/sc/schleuder/gemset.nix b/pkgs/by-name/sc/schleuder/gemset.nix
index f50cd8ed9ff9..8d5fdaedbfc8 100644
--- a/pkgs/by-name/sc/schleuder/gemset.nix
+++ b/pkgs/by-name/sc/schleuder/gemset.nix
@@ -1,388 +1,462 @@
 {
   activemodel = {
-    dependencies = [ "activesupport" ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["activesupport"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0zz32997k2fsyd0fzrh8f79yjr6hv3i4j9wykkxncl02j8dhrkay";
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ww7b1aw94qgvxfkik2w05p2r1b5ir9gr8gvjssji1yz1wlz58n6";
       type = "gem";
     };
-    version = "6.1.7.7";
+    version = "7.2.4";
   };
   activerecord = {
-    dependencies = [
-      "activemodel"
-      "activesupport"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["activemodel" "activesupport" "timeout"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0qzymgyrvw2k32ldabp2jr0zgp6z9w8smyb946qgvs9zfs4n2qnn";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1r8isilp9d6q2d14nh4n2wghy0dncvslq6ajnq69wijcdbmrsm5k";
       type = "gem";
     };
-    version = "6.1.7.7";
+    version = "7.2.4";
   };
   activesupport = {
-    dependencies = [
-      "concurrent-ruby"
-      "i18n"
-      "minitest"
-      "tzinfo"
-      "zeitwerk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["base64" "benchmark" "bigdecimal" "concurrent-ruby" "connection_pool" "drb" "i18n" "logger" "minitest" "securerandom" "tzinfo"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0r2i9b0pm0b1dy8fc7kyls1g7f0bcnyq53v825rykibzdqfqdfgp";
+      remotes = ["https://rubygems.org"];
+      sha256 = "120779q3mlqqranfr3nzvnh2bk4sb36yv1kvlvdpa5hi3srjfw5r";
       type = "gem";
     };
-    version = "6.1.7.7";
+    version = "7.2.4";
+  };
+  base64 = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0yx9yn47a8lkfcjmigk79fykxvr80r4m1i35q82sxzynpbm7lcr7";
+      type = "gem";
+    };
+    version = "0.3.0";
   };
   bcrypt = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0clhya4p8lhjj7hp31inp321wgzb0b5wbwppmya5sw1dikl7400z";
+      type = "gem";
+    };
+    version = "3.1.22";
+  };
+  benchmark = {
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16a0g2q40biv93i1hch3gw8rbmhp77qnnifj1k0a6m7dng3zh444";
+      remotes = ["https://rubygems.org"];
+      sha256 = "0v1337j39w1z7x9zs4q7ag0nfv4vs4xlsjx2la0wpv8s6hig2pa6";
       type = "gem";
     };
-    version = "3.1.20";
+    version = "0.5.0";
+  };
+  bigdecimal = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "14z5ral6jibpj9vpwrgbxjji5j7q3iw1imh0hk301lzpq76j6svq";
+      type = "gem";
+    };
+    version = "4.1.4";
   };
   charlock_holmes = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
+      remotes = ["https://rubygems.org"];
       sha256 = "1c1dws56r7p8y363dhyikg7205z59a3bn4amnv2y488rrq8qm7ml";
       type = "gem";
     };
     version = "0.7.9";
   };
   concurrent-ruby = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1qfi2ns3zwkgq616fc127xiqhan7g7m7gqpwriwcr34nds1vxwdj";
+      type = "gem";
+    };
+    version = "1.3.8";
+  };
+  connection_pool = {
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1kmhr3pz2nmhnq0nqlicqfwfmkzkcl835g7sw1gjjhjvhz8g2sf3";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1b8nlxr5z843ii7hfk6igpr5acw3k2ih9yjrgkyz2gbmallgjkz5";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "2.5.5";
   };
   daemons = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
+      remotes = ["https://rubygems.org"];
       sha256 = "07cszb0zl8mqmwhc8a2yfg36vi6lbgrp4pa5bvmryrpcz9v6viwg";
       type = "gem";
     };
     version = "1.4.1";
   };
+  date = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1myyx6sq69bvp8xynfi1inc9aa6qwhkg4imii0z84pbmd3ci5vj3";
+      type = "gem";
+    };
+    version = "3.7.1";
+  };
+  drb = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "06315ss5q40233kalvl1hphah4ajvi8w1k63k4ag8fppls350mpr";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+  ethon = {
+    dependencies = ["ffi" "logger"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1cp7dnp9bxa2jvajdqzjklhld63h77l70hk53n51w8p6s2v1fmw0";
+      type = "gem";
+    };
+    version = "0.19.2";
+  };
   eventmachine = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
+      remotes = ["https://rubygems.org"];
       sha256 = "0wh9aqb0skz80fhfn66lbpr4f86ya2z5rx6gm5xlfhd05bj1ch4r";
       type = "gem";
     };
     version = "1.2.7";
   };
+  ffi = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1kqasqvy8d7r09ri4n6bkdwbk63j7afd9ilsw34nzlgh0qp69ldw";
+      type = "gem";
+    };
+    version = "1.17.4";
+  };
   gpgme = {
-    dependencies = [ "mini_portile2" ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["mini_portile2"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "sha256-Guv9Lrg7dFNB5vQW8xhZdWivWtTX0fVb+rTxB4Ejq6o=";
+      remotes = ["https://rubygems.org"];
+      sha256 = "141pyr9ffrmk1y5in0fbk8ycr78j6rw5x2nf8nxnifqh67w26ccq";
       type = "gem";
     };
-    version = "2.0.26";
+    version = "2.1.2";
   };
   i18n = {
-    dependencies = [ "concurrent-ruby" ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["concurrent-ruby"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ffix518y7976qih9k1lgnc17i3v6yrlh0a3mckpxdb4wc2vrp16";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1dfikmmd9dllirsfq0kjiyxpmlq0afkxm5sslsr97r9g85ifpy80";
       type = "gem";
     };
-    version = "1.14.5";
+    version = "1.15.2";
   };
-  mail = {
-    dependencies = [ "mini_mime" ];
-    groups = [ "default" ];
-    platforms = [ ];
+  logger = {
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "00wwz6ys0502dpk8xprwcqfwyf3hmnx6lgxaiq6vj43mkx43sapc";
+      remotes = ["https://rubygems.org"];
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
       type = "gem";
     };
-    version = "2.7.1";
+    version = "1.7.0";
   };
-  mail-gpg = {
-    dependencies = [
-      "gpgme"
-      "mail"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
+  mail = {
+    dependencies = ["mini_mime" "net-imap" "net-pop" "net-smtp"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1rz936m8nacy7agksvpvkf6b37d1h5qvh5xkrjqvv5wbdqs3cyfj";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1bf9pysw1jfgynv692hhaycfxa8ckay1gjw5hz3madrbrynryfzc";
       type = "gem";
     };
-    version = "0.4.4";
+    version = "2.8.1";
   };
   mini_mime = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
+      remotes = ["https://rubygems.org"];
       sha256 = "1vycif7pjzkr29mfk4dlqv3disc5dn0va04lkwajlpr1wkibg0c6";
       type = "gem";
     };
     version = "1.1.5";
   };
   mini_portile2 = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "149r94xi6b3jbp6bv72f8383b95ndn0p5sxnq11gs1j9jadv0ajf";
+      remotes = ["https://rubygems.org"];
+      sha256 = "12f2830x7pq3kj0v8nz0zjvaw02sv01bqs1zwdrc04704kwcgmqc";
       type = "gem";
     };
-    version = "2.8.6";
+    version = "2.8.9";
   };
   minitest = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1gkslxvkhh44s21rbjvka3zsvfxxrf5pcl6f75rv2vyrzzbgis7i";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1mbpz92ml19rcxxfjrj91gmkif9khb1xpzyw38f81rvglgw1ffrd";
       type = "gem";
     };
-    version = "5.23.1";
+    version = "5.27.0";
   };
   multi_json = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0pb1g1y3dsiahavspyzkdy39j4q377009f6ix0bh1ag4nqw43l0z";
+      remotes = ["https://rubygems.org"];
+      sha256 = "13pabgwf4qd5qn4sl7ci15g5ql038n5z0psip9xabnsbypm32m94";
       type = "gem";
     };
-    version = "1.15.0";
+    version = "1.21.2";
   };
   mustermann = {
-    dependencies = [ "ruby2_keywords" ];
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "163i29mdcr1h0nximk3d51a1fgp7vz3sfasn8p1rjm2d4g3p0qac";
+      type = "gem";
+    };
+    version = "3.1.1";
+  };
+  net-imap = {
+    dependencies = ["date" "net-protocol"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0m70qz27mlv2rhk4j1li6pw797gmiwwqg02vcgxcxr1rq2v53rnb";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1xy56pz3jm14yxwbr8j021zfgan8ai1h55h44yvphdi9g8d9bqws";
       type = "gem";
     };
-    version = "2.0.2";
+    version = "0.7.0";
+  };
+  net-pop = {
+    dependencies = ["net-protocol"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1wyz41jd4zpjn0v1xsf9j778qx1vfrl24yc20cpmph8k42c4x2w4";
+      type = "gem";
+    };
+    version = "0.1.2";
   };
   net-protocol = {
-    dependencies = [ "timeout" ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["timeout"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1a32l4x73hz200cm587bc29q8q9az278syw3x6fkc9d1lv5y0wxa";
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ly8x39gr23blbmfwfyy14lb2v9kg8bj5x0b2r2llyb4dy60rygr";
       type = "gem";
     };
-    version = "0.2.2";
+    version = "0.4.0";
   };
   net-smtp = {
-    dependencies = [ "net-protocol" ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["net-protocol"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0amlhz8fhnjfmsiqcjajip57ici2xhw089x7zqyhpk51drg43h2z";
+      remotes = ["https://rubygems.org"];
+      sha256 = "0hwiqplhi29kfjl8jm0rhl51qv6wmxfynl4qap1dhv9xdwc4bm1x";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "0.3.4";
   };
   rack = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0hj0rkw2z9r1lcg2wlrcld2n3phwrcgqcp7qd1g9a7hwgalh2qzx";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ny25x64bp17y0sh6c8s51nmqwvzq397fs2wmdhc59v0z8zns450";
       type = "gem";
     };
-    version = "2.2.9";
+    version = "2.2.26";
   };
   rack-protection = {
-    dependencies = [ "rack" ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["rack"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1d6irsigm0i4ig1m47c94kixi3wb8jnxwvwkl8qxvyngmb73srl2";
+      remotes = ["https://rubygems.org"];
+      sha256 = "0xsz78hccgza144n37bfisdkzpr2c8m0xl6rnlzgxdbsm1zrkg7r";
       type = "gem";
     };
-    version = "2.2.4";
+    version = "3.1.0";
   };
   rake = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
+      remotes = ["https://rubygems.org"];
+      sha256 = "009p524zl0p0kfa65nii8wdmaigkmawv9pbvlcffky7islmmp0nb";
       type = "gem";
     };
-    version = "13.2.1";
+    version = "13.4.2";
   };
-  ruby2_keywords = {
-    groups = [ "default" ];
-    platforms = [ ];
+  schleuder = {
+    dependencies = ["activerecord" "bcrypt" "charlock_holmes" "gpgme" "mail" "net-smtp" "rake" "sinatra" "sinatra-contrib" "sqlite3" "thin" "thor" "typhoeus"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1vz322p8n39hz3b4a9gkmz9y7a5jaz41zrm2ywf31dvkqm03glgz";
+      remotes = ["https://rubygems.org"];
+      sha256 = "184sci4yvmvknvx2nd4bghn25y38lqch07iqmmyw5jhr1riskhxh";
       type = "gem";
     };
-    version = "0.0.5";
+    version = "5.0.0";
   };
-  schleuder = {
-    dependencies = [
-      "activerecord"
-      "bcrypt"
-      "charlock_holmes"
-      "gpgme"
-      "mail"
-      "mail-gpg"
-      "rake"
-      "sinatra"
-      "sinatra-contrib"
-      "sqlite3"
-      "thin"
-      "thor"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0lxmi7402v5qkajx3j5bydarxf3lbm1kzpwgy7zsmc7l28mcv8wx";
-      type = "gem";
-    };
-    version = "4.0.3";
+  securerandom = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1cd0iriqfsf1z91qg271sm88xjnfd92b832z49p1nd542ka96lfc";
+      type = "gem";
+    };
+    version = "0.4.1";
   };
   sinatra = {
-    dependencies = [
-      "mustermann"
-      "rack"
-      "rack-protection"
-      "tilt"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["mustermann" "rack" "rack-protection" "tilt"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0wkc079h6hzq737j4wycpnv7c38mhd0rl33pszyy7768zzvyjc9y";
+      remotes = ["https://rubygems.org"];
+      sha256 = "00541cnypsh1mnilfxxqlz6va9afrixf9m1asn4wzjp5m59777p8";
       type = "gem";
     };
-    version = "2.2.4";
+    version = "3.1.0";
   };
   sinatra-contrib = {
-    dependencies = [
-      "multi_json"
-      "mustermann"
-      "rack-protection"
-      "sinatra"
-      "tilt"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["multi_json" "mustermann" "rack-protection" "sinatra" "tilt"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0s6c1k3zzxp3xa7libvlpqaby27124rccyyxcsly04ih904cxk33";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1dmq55100bjsmz64avcw07083qvd8vccbd3wk4b605fg66sm0g1w";
       type = "gem";
     };
-    version = "2.2.4";
+    version = "3.1.0";
   };
   sqlite3 = {
-    groups = [ "default" ];
-    platforms = [ ];
+    dependencies = ["mini_portile2"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "08irz5llz31im8pmkk5k0kw433jyyji1qa98xkdmpphncdjr38am";
+      type = "gem";
+    };
+    version = "1.6.9";
+  };
+  syslog = {
+    dependencies = ["logger"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1z1wa639c278bsipczn6kv8b13fj85pi8gk7x462chqx6k0wm0ax";
+      remotes = ["https://rubygems.org"];
+      sha256 = "0wklh86rhpiff34ja0hda5pwdfywybjvb50hqhz90wpyhblqmhy4";
       type = "gem";
     };
-    version = "1.4.4";
+    version = "0.4.0";
   };
   thin = {
-    dependencies = [
-      "daemons"
-      "eventmachine"
-      "rack"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
+    dependencies = ["daemons" "eventmachine" "rack"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
       sha256 = "08g1yq6zzvgndj8fd98ah7pp8g2diw28p8bfjgv7rvjvp8d2am8w";
       type = "gem";
     };
     version = "1.8.2";
   };
   thor = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1yhrnp9x8qcy5vc7g438amd5j9sw83ih7c30dr6g6slgw9zj3g29";
+      remotes = ["https://rubygems.org"];
+      sha256 = "0wsy88vg2mazl039392hqrcwvs5nb9kq8jhhrrclir2px1gybag3";
       type = "gem";
     };
-    version = "0.20.3";
+    version = "1.5.0";
   };
   tilt = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0p3l7v619hwfi781l3r7ypyv1l8hivp09r18kmkn6g11c4yr1pc2";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1xx4pdlf8yqjaffwh465hg9q56a9093ibiyi0l5cgqg7jghk5j5q";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "2.10.0";
   };
   timeout = {
-    groups = [ "default" ];
-    platforms = [ ];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16mvvsmx90023wrhf8dxc1lpqh0m8alk65shb7xcya6a9gflw7vg";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1jxcji88mh6xsqz0mfzwnxczpg7cyniph7wpavnavfz7lxl77xbq";
       type = "gem";
     };
-    version = "0.4.1";
+    version = "0.6.1";
   };
-  tzinfo = {
-    dependencies = [ "concurrent-ruby" ];
-    groups = [ "default" ];
-    platforms = [ ];
+  typhoeus = {
+    dependencies = ["ethon"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16w2g84dzaf3z13gxyzlzbf748kylk5bdgg3n1ipvkvvqy685bwd";
+      remotes = ["https://rubygems.org"];
+      sha256 = "08dl51mb7csmbr46s3xbqm961kpk9k177xhs3453bhwbj03xd5n1";
       type = "gem";
     };
-    version = "2.0.6";
+    version = "1.8.0";
   };
-  zeitwerk = {
-    groups = [ "default" ];
-    platforms = [ ];
+  tzinfo = {
+    dependencies = ["concurrent-ruby"];
+    groups = ["default"];
+    platforms = [];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1kr2731z8f6cj23jxh67cdnpkrnnfwbrxj1hfhshls4mp8i8drmj";
+      remotes = ["https://rubygems.org"];
+      sha256 = "16w2g84dzaf3z13gxyzlzbf748kylk5bdgg3n1ipvkvvqy685bwd";
       type = "gem";
     };
-    version = "2.6.15";
+    version = "2.0.6";
   };
 }
