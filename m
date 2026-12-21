From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] dawarich: 1.24.0 -> 1.25.0
Date: Mon, 21 Dec 2026 21:33:51 +0000
Message-ID: <605724.patch.eb9c4c588eb2@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/eb9c4c588eb273f6df5decb04c36781998d8f748
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Freika/dawarich/releases/tag/1.25.0
---
 .../da/dawarich/0001-build-ffi-gem.diff       |  18 -
 .../da/dawarich/0001-reproducible-assets.diff |  28 ++
 .../da/dawarich/0002-reproducible-assets.diff |  28 --
 pkgs/by-name/da/dawarich/gemset.nix           | 359 +++++++++---------
 pkgs/by-name/da/dawarich/package.nix          |   8 +-
 pkgs/by-name/da/dawarich/sources.json         |   4 +-
 6 files changed, 212 insertions(+), 233 deletions(-)
 delete mode 100644 pkgs/by-name/da/dawarich/0001-build-ffi-gem.diff
 create mode 100644 pkgs/by-name/da/dawarich/0001-reproducible-assets.diff
 delete mode 100644 pkgs/by-name/da/dawarich/0002-reproducible-assets.diff

diff --git a/pkgs/by-name/da/dawarich/0001-build-ffi-gem.diff b/pkgs/by-name/da/dawarich/0001-build-ffi-gem.diff
deleted file mode 100644
index 71507aa88243..000000000000
--- a/pkgs/by-name/da/dawarich/0001-build-ffi-gem.diff
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/Gemfile.lock b/Gemfile.lock
-index b8ab4ef..df40762 100644
---- a/Gemfile.lock
-+++ b/Gemfile.lock
-@@ -208,12 +208,7 @@ GEM
-     faraday-net_http (3.4.4)
-       net-http (~> 0.5)
-     ffaker (2.25.0)
--    ffi (1.17.4-aarch64-linux-gnu)
--    ffi (1.17.4-arm-linux-gnu)
--    ffi (1.17.4-arm64-darwin)
--    ffi (1.17.4-x86-linux-gnu)
--    ffi (1.17.4-x86_64-darwin)
--    ffi (1.17.4-x86_64-linux-gnu)
-+    ffi (1.17.4)
-     fit4ruby (3.13.0)
-       bindata (~> 2.4.14)
-     flipper (1.4.2)
diff --git a/pkgs/by-name/da/dawarich/0001-reproducible-assets.diff b/pkgs/by-name/da/dawarich/0001-reproducible-assets.diff
new file mode 100644
index 000000000000..9f9d4b478930
--- /dev/null
+++ b/pkgs/by-name/da/dawarich/0001-reproducible-assets.diff
@@ -0,0 +1,28 @@
+diff --git a/config/initializers/sprockets.rb b/config/initializers/sprockets.rb
+new file mode 100644
+index 000000000..d5ebdad8d
+--- /dev/null
++++ b/config/initializers/sprockets.rb
+@@ -0,0 +1,22 @@
++# frozen_string_literal: true
++module SprocketsManifestExt
++  def save
++    zero_time = Time.at(0).utc
++    @data["files"].each do |(_path, asset)|
++      asset["mtime"] = zero_time
++    end
++
++    super
++  end
++
++  Sprockets::Manifest.prepend self
++end
++
++module SprocketsGzipExt
++  def compress(file, _target)
++    archiver.call(file, source, 0)
++    nil
++  end
++
++  Sprockets::Utils::Gzip.prepend self
++end
diff --git a/pkgs/by-name/da/dawarich/0002-reproducible-assets.diff b/pkgs/by-name/da/dawarich/0002-reproducible-assets.diff
deleted file mode 100644
index 9f9d4b478930..000000000000
--- a/pkgs/by-name/da/dawarich/0002-reproducible-assets.diff
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/config/initializers/sprockets.rb b/config/initializers/sprockets.rb
-new file mode 100644
-index 000000000..d5ebdad8d
---- /dev/null
-+++ b/config/initializers/sprockets.rb
-@@ -0,0 +1,22 @@
-+# frozen_string_literal: true
-+module SprocketsManifestExt
-+  def save
-+    zero_time = Time.at(0).utc
-+    @data["files"].each do |(_path, asset)|
-+      asset["mtime"] = zero_time
-+    end
-+
-+    super
-+  end
-+
-+  Sprockets::Manifest.prepend self
-+end
-+
-+module SprocketsGzipExt
-+  def compress(file, _target)
-+    archiver.call(file, source, 0)
-+    nil
-+  end
-+
-+  Sprockets::Utils::Gzip.prepend self
-+end
diff --git a/pkgs/by-name/da/dawarich/gemset.nix b/pkgs/by-name/da/dawarich/gemset.nix
index d24731d972d0..838247ec2f50 100644
--- a/pkgs/by-name/da/dawarich/gemset.nix
+++ b/pkgs/by-name/da/dawarich/gemset.nix
@@ -241,10 +241,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0456x4wxahdscbld1z2lqr6kamdf06agnhfffl7261zfsvkwf5wi";
+      sha256 = "0qnyv445xndwiks86azzq22pih1b3nlx5q6nbbb1vw5d070bj4sy";
       type = "gem";
     };
-    version = "2.9.2";
+    version = "2.10.0";
   };
   aes_key_wrap = {
     groups = [ "default" ];
@@ -262,10 +262,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mfb8kf2a4qmam6jvlrsb38zqh9gk3y1vhbx8iaxji4i8gi1hjh8";
+      sha256 = "1jr78bg0lnpp4ipyxw74hqv85cqmmhqyjqxfgw1j1ws9bwdllsn9";
       type = "gem";
     };
-    version = "0.1.3";
+    version = "0.1.5";
   };
   anyway_config = {
     dependencies = [ "ruby-next-core" ];
@@ -273,10 +273,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01lkgif3mca80cc21lv1ww9mgr1nx2275h6hsgf044pq65r7lygn";
+      sha256 = "1j7yb3lpvahlm2f3v3s781h6x1y26q18ysvpn3cqcykwz25942qm";
       type = "gem";
     };
-    version = "2.8.0";
+    version = "2.9.1";
   };
   apple_id = {
     dependencies = [
@@ -335,30 +335,30 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g1yjdchydvk44v4303rjhb5sfb73nzbrvipnr5cdr7v5k4sl46v";
+      sha256 = "0xz1pr4qw976rck5f65264bxn0wdqddh5xz63d1s2ca96ppgbh7f";
       type = "gem";
     };
-    version = "0.2.3";
+    version = "0.2.5";
   };
   aws-eventstream = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fqqdqg15rgwgz3mn4pj91agd20csk9gbrhi103d20328dfghsqi";
+      sha256 = "15nf544xhbhxgm4d38479yifqjspa41ysjp58h1v0jyzc6fakdnf";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.4.1";
   };
   aws-partitions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jl9v6vrqgqvic7928z92sq8nwr41zpvpdaxdib56ib524qcgx3n";
+      sha256 = "1xp3x151zrjr1gz8m5x0i91gh5wsfkwm8byhalyq1i1yaqjsb5wg";
       type = "gem";
     };
-    version = "1.1287.0";
+    version = "1.1310.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -375,10 +375,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1iljck5b1s02vagyvgivg9j81nk2wl721qwfd33cws7ngyfd2am9";
+      sha256 = "1cnbqqvkqzp8daxfgfyw4cwjbcd5hg241l1v1rih9bnmzwkaslz6";
       type = "gem";
     };
-    version = "3.257.0";
+    version = "3.271.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -389,10 +389,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1756vjcbz034aw7mzyqxh13bgsssgz573sc7mk0xbs9vpfbh0jq9";
+      sha256 = "0lw8ypfa5jh0pdqb6hgxnraybfp81ky6h2s8s25s5y9llky8dgnx";
       type = "gem";
     };
-    version = "1.132.0";
+    version = "1.145.0";
   };
   aws-sdk-s3 = {
     dependencies = [
@@ -404,10 +404,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0w28cmiam6x121800wipqfzkd8m2xsp6xv1d7b62ig2glkrl0i0j";
+      sha256 = "1xgsp75fdi4acalflkxiyl48vs8sihwm7h1l006snz7bv3hnmxqn";
       type = "gem";
     };
-    version = "1.232.1";
+    version = "1.245.0";
   };
   aws-sigv4 = {
     dependencies = [ "aws-eventstream" ];
@@ -485,10 +485,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06xz31vjlw3drpl27csk8q9ymi8ay0f85mb356h79kg62mq275na";
+      sha256 = "1drb6a74qfzdilyjfx6vhcmps4mj15h14zmw4k9y7xbbvbf4kmzh";
       type = "gem";
     };
-    version = "1.26.0";
+    version = "1.26.2";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -500,10 +500,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11p3zrk1rqwl1a5ar19m1rabvfd0963gvdj7rlnnqphi869wd73m";
+      sha256 = "01vyq7yn1g5psz4fm67y4l25sv3yi97scjf89cpq89a99qhybafg";
       type = "gem";
     };
-    version = "8.0.6";
+    version = "8.1.0";
   };
   builder = {
     groups = [
@@ -585,10 +585,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jcr6rjfb3q0jpnivpl1dw7iz2mwvsxv0zh7ipr317qqhzgdfj18";
+      sha256 = "002v6abnhv31xni2nrs5a341922zadh19wyk754lrxgcknivp8hr";
       type = "gem";
     };
-    version = "5.2.1";
+    version = "5.3.0";
   };
   chunky_png = {
     groups = [ "default" ];
@@ -639,10 +639,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02ifws3c4x7b54fv17sm4cca18d2pfw1saxpdji2lbd1f6xgbzrk";
+      sha256 = "0pnbi727fxfsaxzyjafzyx08w0pgw3fs5s067rsrd4q3w0zfxy70";
       type = "gem";
     };
-    version = "3.0.2";
+    version = "3.0.3";
   };
   crack = {
     dependencies = [
@@ -695,10 +695,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gz7r2kazwwwyrwi95hbnhy54kwkfac5swh2gy5p5vw36fn38lbf";
+      sha256 = "1y5rf6g10xb9yp526j84ag7in0r2gx767ssmsij8dni8crpz38qm";
       type = "gem";
     };
-    version = "3.3.5";
+    version = "3.3.7";
   };
   data_migrate = {
     dependencies = [
@@ -715,32 +715,14 @@
     version = "11.3.1";
   };
   date = {
-    groups = [
-      "default"
-      "development"
-      "staging"
-      "test"
-    ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "ruby";
-      }
-    ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h0db8r2v5llxdbzkzyllkfniqw9gm092qn7cbaib73v9lw0c3bm";
+      sha256 = "105m4y6iwannk0vmn43px6rh8mlczp1bispq6hsxksr49rf99b0q";
       type = "gem";
     };
-    version = "3.5.1";
+    version = "3.6.0";
   };
   debug = {
     dependencies = [
@@ -996,10 +978,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vmb5wpiz7mf2r6vjvhvfp38rrfvqjzmv7m3max0s6v28j641d4v";
+      sha256 = "13r8mjqk8slscc8rxfhfrqglks131sb78ay4dklcafd7xm6ia247";
       type = "gem";
     };
-    version = "2.14.4";
+    version = "2.15.1";
   };
   faraday-follow_redirects = {
     dependencies = [ "faraday" ];
@@ -1018,10 +1000,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "125m3qri52vwh5v9dhq0dkqxf8629cxrf99yyc01pva72wasyy0f";
+      sha256 = "0difl8kbbhz1pirq8prpv42p0rgqfrrz8gfc93h4wx9q9v1r8w1f";
       type = "gem";
     };
-    version = "3.4.4";
+    version = "3.5.0";
   };
   ffaker = {
     groups = [
@@ -1197,10 +1179,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lbw8lqzjv17vnwb9vy5ki4jiyihybcc5h2rmcrqiz1xa6y9s1ww";
+      sha256 = "0jannv30qa4xanmcb71cs9zhpklqaqbrnj09rhd9dwzyyfw28rqb";
       type = "gem";
     };
-    version = "1.2.1";
+    version = "1.3.0";
   };
   hashie = {
     dependencies = [ "logger" ];
@@ -1223,10 +1205,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0f4wv9zvv2j57ck19xrladm5s5sn45g3xlqg78qa8jhcm9a6mjlg";
+      sha256 = "1lh0bbdpq5axqblwsw5qqdk43sd6zkfl0qg56kcbzmbhr8lwz5aw";
       type = "gem";
     };
-    version = "0.24.2";
+    version = "0.24.3";
   };
   i18n = {
     dependencies = [ "concurrent-ruby" ];
@@ -1250,10 +1232,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p69yh21qc7s6ydgl0f7z30zwqq137wkx4d19vg7c6sa871nb0qj";
+      sha256 = "0kgq1nazppxhya3dk4yxhrrndqyqzpk2crkn7332vsmw7qip130l";
       type = "gem";
     };
-    version = "0.9.0";
+    version = "0.11.0";
   };
   importmap-rails = {
     dependencies = [
@@ -1293,10 +1275,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p8000b68iw14byanj6d8w9kfj3vgj7bxda8aj5bgbxhc6a08mgm";
+      sha256 = "1m8lcj26n7qchw21iaafk96mzsqj8b6kjnr455k430269jzrppc3";
       type = "gem";
     };
-    version = "0.9.3";
+    version = "0.9.5";
   };
   irb = {
     dependencies = [
@@ -1327,10 +1309,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qs8a9vprg7s8krgq4s0pygr91hclqqyz98ik15p0m1sf2h5956y";
+      sha256 = "09qxdzs9q1780jmnp40nbzs42p2fl939z476l83gxjfnpnn5dvjm";
       type = "gem";
     };
-    version = "1.18.0";
+    version = "1.19.0";
   };
   jmespath = {
     groups = [ "default" ];
@@ -1352,10 +1334,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pqrpn0wkxvhcrwm4i0z9ailjj7if45zkkih0hij2k1q25xpwvcf";
+      sha256 = "1n1v9rhb19cnf1a89s6yvvhw394jy8qnqx9sg8bn12g5zpwcrrrw";
       type = "gem";
     };
-    version = "3.0.2";
+    version = "3.1.0";
   };
   json-jwt = {
     dependencies = [
@@ -1428,10 +1410,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gia8irryvfhcr6bsr64kpisbgdbqjsqfgrk12a11incmpwny1y4";
+      sha256 = "1pnhvy94f3f05g2pyrqw7cc4k10876rmnhriwqv52rfsnkmrxrcj";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kaminari-actionview = {
     dependencies = [
@@ -1442,10 +1424,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02f9ghl3a9b5q7l079d3yzmqjwkr4jigi7sldbps992rigygcc0k";
+      sha256 = "0q09a24gvi3pn05whhgl1clgamj2qs04a162ksc4jw8dja6r78y4";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kaminari-activerecord = {
     dependencies = [
@@ -1456,20 +1438,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0c148z97s1cqivzbwrak149z7kl1rdmj7dxk6rpkasimmdxsdlqd";
+      sha256 = "0hrh2vrara8k2dbda3b0vwh66hv2xy3c7yjs3n09rx0l016ip1sd";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kaminari-core = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zw3pg6kj39y7jxakbx7if59pl28lhk98fx71ks5lr3hfgn6zliv";
+      sha256 = "1x4mdk1k02sn3rngv3lkjza4dhspv6j5d5q1m5h2m1s17zhwn81i";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   language_server-protocol = {
     groups = [
@@ -1515,6 +1497,7 @@
     dependencies = [
       "actionpack"
       "activesupport"
+      "logger"
       "railties"
       "request_store"
     ];
@@ -1522,10 +1505,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05nzwq2a5jyhcf0w4mbd3dd9yxd6q7zgadsi33f1jl5ra0gjq1rl";
+      sha256 = "14bas220zv5913lf8ginnv2z897rl8jp3wrw4ijsfmm3a8iyvm9j";
       type = "gem";
     };
-    version = "0.15.0";
+    version = "0.16.0";
   };
   loofah = {
     dependencies = [
@@ -1592,10 +1575,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gppwqmc5smzcjw8dxdgrpmab84225x2x19wwzbgz37n7plkpzkk";
+      sha256 = "00v5nvkwlj2lrv8ynpys03zmliz4pdslqlp092k39m7llcnrk13k";
       type = "gem";
     };
-    version = "1.6.0";
+    version = "1.11.0";
   };
   method_source = {
     groups = [
@@ -1652,20 +1635,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wfnqyfayx9n9j7x871v2ars4hjhfisi1dl24fa64ylq3mns6ghm";
+      sha256 = "0vh733a365lw2dpa8zvdmr35715kfrm9hqsli8g67248maakadzz";
       type = "gem";
     };
-    version = "6.0.6";
+    version = "6.1.0";
   };
   msgpack = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yry1bcnbl0c5xwg173n5y647596r8ydmsppa01c5l8d6lnw44a4";
+      sha256 = "0cyzl8cshfjkvhm980aak1fp5czli9zjqpfrx3k4g42z3dvfrvyz";
       type = "gem";
     };
-    version = "1.8.4";
+    version = "1.8.7";
   };
   multi_json = {
     groups = [ "default" ];
@@ -1689,15 +1672,18 @@
     version = "0.9.1";
   };
   net-http = {
-    dependencies = [ "uri" ];
+    dependencies = [
+      "net-protocol"
+      "uri"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15k96fj6qwbaiv6g52l538ass95ds1qwgynqdridz29yqrkhpfi5";
+      sha256 = "09vwk1kab811q2qyk9yh9imc6naz22zzfarzqirljwh5gbizcbqs";
       type = "gem";
     };
-    version = "0.9.1";
+    version = "0.10.0";
   };
   net-imap = {
     dependencies = [
@@ -1708,10 +1694,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q1nq8mx22v9sn1296s45nm6dni42y3m3s1f4pg5dn3mx4xmgjdm";
+      sha256 = "1ngnmjc7vc4k06dyapgid2gxc4si6yr092sidfps6r3v49ibnc7b";
       type = "gem";
     };
-    version = "0.6.7";
+    version = "0.6.8";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -1730,10 +1716,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wklahcafcib6jwrr3angj7zzcb9csq3c0xj3axldb8w9wyhqcds";
+      sha256 = "0ly8x39gr23blbmfwfyy14lb2v9kg8bj5x0b2r2llyb4dy60rygr";
       type = "gem";
     };
-    version = "0.3.0";
+    version = "0.4.0";
   };
   net-smtp = {
     dependencies = [ "net-protocol" ];
@@ -1741,10 +1727,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dh7nzjp0fiaqq1jz90nv4nxhc2w359d7c199gmzq965cfps15pd";
+      sha256 = "0g4gcydr0hza3wiizny0p5q4phl3fkhfsa4r5xir8bbb9p03q41m";
       type = "gem";
     };
-    version = "0.5.1";
+    version = "0.5.2";
   };
   nio4r = {
     groups = [ "default" ];
@@ -1791,24 +1777,21 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b42dax3qwm1zbz86c9zcii7v45vi6c3rp083dyadjn2jcpnlwrg";
+      sha256 = "0dg8xysbxpv5a3xbpzf32agk3ra8x2l58jpglgf1q8qc0d2mm4k9";
       type = "gem";
     };
-    version = "2.0.25";
+    version = "2.1.0";
   };
   oj = {
-    dependencies = [
-      "bigdecimal"
-      "ostruct"
-    ];
+    dependencies = [ "bigdecimal" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1drx92qdfpw5q0bljgjds63sajqlr2q13xys3h7qajjlisnd68bs";
+      sha256 = "01h3fdx98f9m7kvqkgcr4yn8s3cjf8y1fcwcpxmbm718xy9rnbba";
       type = "gem";
     };
-    version = "3.17.7";
+    version = "3.17.8";
   };
   omniauth = {
     dependencies = [
@@ -1959,14 +1942,16 @@
     groups = [
       "default"
       "development"
+      "staging"
+      "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n0w07z55hsrb803sl20vcmr8hkay1lsff7c1a55ajdnsxgrq1g1";
+      sha256 = "0vvs2sar7wnw70j1jc1kv1k23m5grc0ci3bbrcf6mkh18683wnpp";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.3.0";
   };
   parallel_tests = {
     dependencies = [ "parallel" ];
@@ -1995,10 +1980,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a4q5h2hcihk79dbr20scgkm56l79qp7fsvfvkxlv8nmapvxg9i1";
+      sha256 = "13z5jwb190xmvxq9kmdz82mi306bkl78h4fqw9g446dryxmggy32";
       type = "gem";
     };
-    version = "3.3.12.0";
+    version = "3.3.14.0";
   };
   patience_diff = {
     dependencies = [ "optimist" ];
@@ -2019,10 +2004,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16caca7lcz5pwl82snarqrayjj9j7abmxqw92267blhk7rbd120k";
+      sha256 = "1yval9rdbc0p01dmf8zwm953w1hk0ggdp1pgr7a87s442983ddgp";
       type = "gem";
     };
-    version = "1.6.3";
+    version = "1.7.0";
   };
   posthog-rails = {
     dependencies = [
@@ -2033,10 +2018,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pfz79a0b3s9xb98h3nvk4qbgahzbqdbsmkzhwvjsbjq10v76wsd";
+      sha256 = "18ck04xv985n268d9d2k2lgzim8sbhivrykkm6mwlfzfrmpvzv8d";
       type = "gem";
     };
-    version = "3.18.6";
+    version = "3.26.6";
   };
   posthog-ruby = {
     dependencies = [ "concurrent-ruby" ];
@@ -2044,10 +2029,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rngrx228ribk9gnwhhjy2wlc829i2gp47irpw48bj4gzwrl6dhp";
+      sha256 = "0y58xyipfnj2aqn3wr8730ddx29llribfa133kz4misvqv49aj1b";
       type = "gem";
     };
-    version = "3.23.7";
+    version = "3.34.3";
   };
   pp = {
     dependencies = [ "prettyprint" ];
@@ -2082,6 +2067,7 @@
     groups = [
       "default"
       "development"
+      "staging"
       "test"
     ];
     platforms = [
@@ -2100,10 +2086,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
+      sha256 = "1m5pqkp8rdk0bkxxz3bp3vn8pn3bd9a97dkl8wfh1kyplrzdamfm";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   prism = {
     groups = [
@@ -2112,13 +2098,26 @@
       "staging"
       "test"
     ];
-    platforms = [ ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "mingw";
+      }
+      {
+        engine = "mingw";
+      }
+      {
+        engine = "ruby";
+      }
+    ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11ggfikcs1lv17nhmhqyyp6z8nq5pkfcj6a904047hljkxm0qlvv";
+      sha256 = "1wq1fqa52h90hynqcbwf35iydnv4fl03y4pvj0rii4qfx9npq2hw";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "2.1.0";
   };
   prometheus-client = {
     dependencies = [ "base64" ];
@@ -2204,10 +2203,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yw6nvkvddriacmva8hm0za0961d6j96dm7zm6748rmyzcfqgvf8";
+      sha256 = "1p7fdhxg6kgxgnn389dw12z3xm5m74wp06yimdg1gl54r4s9lv9s";
       type = "gem";
     };
-    version = "8.0.2";
+    version = "8.1.2";
   };
   pundit = {
     dependencies = [ "activesupport" ];
@@ -2254,10 +2253,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1isfvhl6r55ddxwq8qsmn6zbljfmzjgq5zszjhm7mg1y8rgciv0z";
+      sha256 = "1k0d8vpg160wjnp344wyn3jp70c8paz3nhglrzninihciz8c2dc2";
       type = "gem";
     };
-    version = "3.2.8";
+    version = "3.2.9";
   };
   rack-attack = {
     dependencies = [ "rack" ];
@@ -2312,10 +2311,10 @@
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
@@ -2341,15 +2340,16 @@
     groups = [
       "default"
       "development"
+      "staging"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qy4ylhcfdn65a5mz2hly7g9vl0g13p5a0rmm6sc0sih5ilkcnh0";
+      sha256 = "1s212a39z3v1ksgnhvwddsiq2n7dr4cqvzdnq4pmfb00rivx265i";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.3.0";
   };
   rackup = {
     dependencies = [ "rack" ];
@@ -2438,10 +2438,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ld4k5l8qnmxm1725p12qqzrbfwnhl5n2fy1arkxfy5912cs0apn";
+      sha256 = "02i0ijkfwgvwmvciqd11n9kk5j0ry3xr6sa0j77r1f167jg7nak8";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "1.10.0";
   };
   railties = {
     dependencies = [
@@ -2579,10 +2579,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sf4909q2mr9z0rpygv94z12b0yamg07gz8cba2mi5k3m448rgq3";
+      sha256 = "02pn63i2r5z44hcfhxbaag9rvqsyznsliivnn7f3dzaw1a43gz5y";
       type = "gem";
     };
-    version = "8.0.0";
+    version = "8.1.0";
   };
   redis = {
     groups = [
@@ -2603,10 +2603,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0baj2r8wa6imzfndyz6cj732v8nq02wy7nicfciqdr5zgdfbqlai";
+      sha256 = "0xgxcc17p8h96ns37y4gvjwf4pb5bv90zxa16615lyg644mcn838";
       type = "gem";
     };
-    version = "0.30.1";
+    version = "0.31.0";
   };
   regexp_parser = {
     groups = [
@@ -2617,10 +2617,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fwfw26a32rps78920nn29shqg2zmqv72i89j1fap41isshida9m";
+      sha256 = "0fwarpnqm6b0vy4yx3mhrx12zi0v435d0ywm8q4z1rjp9y0lf18x";
       type = "gem";
     };
-    version = "2.12.0";
+    version = "2.13.4";
   };
   reline = {
     dependencies = [ "io-console" ];
@@ -2793,10 +2793,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bcbh9yv6cs6pv299zs4bvalr8yxa51kcdd1pjl60yv625j3r0m8";
+      sha256 = "0saldf4kdq8d6fipcnfjq8bj9hkwv2vg98y6rc2rh4c8jxnz2ky6";
       type = "gem";
     };
-    version = "3.13.6";
+    version = "3.13.7";
   };
   rspec-expectations = {
     dependencies = [
@@ -2812,10 +2812,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dl8npj0jfpy31bxi6syc7jymyd861q277sfr6jawq2hv6hx791k";
+      sha256 = "0d9gs81alv270yxfx8082g6z4f301ifdnzx8hl6mpzv7sfk8qlxz";
       type = "gem";
     };
-    version = "3.13.5";
+    version = "3.13.6";
   };
   rspec-mocks = {
     dependencies = [
@@ -2831,10 +2831,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0iqxmw0knjiz5nf6pgr8ihs6cjzh89f0ppj3fqiz8cvms79x6sh8";
+      sha256 = "0c1acydkadw3r27vx07glfldasgc1bwcxairc359hq2a0prpyp7a";
       type = "gem";
     };
-    version = "3.13.8";
+    version = "3.13.9";
   };
   rspec-rails = {
     dependencies = [
@@ -2854,10 +2854,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pr29snnnlgkqv80vbi4795l6rxq3l47x5rl7lyni4h8zj95c8q6";
+      sha256 = "1gpkvfjb8dl2k54886y6m7jw30349y111m0jwib4nr3xgx76lv2y";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.0";
   };
   rspec-support = {
     groups = [
@@ -2869,10 +2869,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z64h5rznm2zv21vjdjshz4v0h7bxvg02yc6g7yzxakj11byah06";
+      sha256 = "1mpzl1c5537wd36h4m1g2rvwbz2xlchfgpv3k2fkwzlv60q005p4";
       type = "gem";
     };
-    version = "3.13.7";
+    version = "3.13.8";
   };
   rswag-api = {
     dependencies = [
@@ -2942,15 +2942,17 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hl2pxa6nydnh3jmgrjkdgmsj19r5yblgialym74w5f5nmjw1d4y";
+      sha256 = "1xigcyc13kn6lc0gs59m2zw5p7y508bqm1jgacx1rsg88sngwxzx";
       type = "gem";
     };
-    version = "1.90.0";
+    version = "1.92.3";
   };
   rubocop-ast = {
     dependencies = [
+      "ast"
       "parser"
       "prism"
+      "racc"
     ];
     groups = [
       "default"
@@ -2959,10 +2961,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nw84xk6vc2ls8sxqvyhxs2agh4l0jrws85d4bi3x0501lq8ijmr";
+      sha256 = "0x6mrbfs8x8qz1abnpczb4wgam0g110r6by7whm51ml5hk988y82";
       type = "gem";
     };
-    version = "1.50.0";
+    version = "1.53.0";
   };
   rubocop-rails = {
     dependencies = [
@@ -2976,20 +2978,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0zjby5icpp5r9gqqnfcl2dcpqsam1y10vnnxz0l063h6snnla5kf";
+      sha256 = "01igzbkf7w1ixrqbrn7amii5c0jviw5w5gki0c2y75gs5r9pqavf";
       type = "gem";
     };
-    version = "2.37.0";
+    version = "2.38.0";
   };
   ruby-next-core = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11lvg530sgxyr7swyv2vsf49fb1s1xd89wgp0axyqv0qnl5x19zn";
+      sha256 = "0y8zamhz6d4nkx4mwxhsi9rvrm7dpsyyig96k8ll6w8jdsc3xfnx";
       type = "gem";
     };
-    version = "1.2.0";
+    version = "1.2.1";
   };
   ruby-progressbar = {
     groups = [
@@ -3012,10 +3014,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15dnb2admqpyw6ipxbaqj4cnfwldwkm11gwrzlf2sa329pa99296";
+      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
       type = "gem";
     };
-    version = "3.6.0";
+    version = "3.7.0";
   };
   sanitize = {
     dependencies = [
@@ -3049,7 +3051,6 @@
     dependencies = [
       "base64"
       "logger"
-      "rexml"
       "rubyzip"
       "websocket"
     ];
@@ -3057,10 +3058,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12fwks0kf5byamizamckh4bv11gkwkh34qbgdcsvpfnalf8z0c5l";
+      sha256 = "13a19zsbbg72wmyxkc2ahfmqjlrcfkvzh8mgyamj1pk6ldnaa6i1";
       type = "gem";
     };
-    version = "4.49.0";
+    version = "4.53.0";
   };
   sentry-rails = {
     dependencies = [
@@ -3071,10 +3072,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0nk0h3nw532n23pfyix5a9mila55bavjvr0cf532wqw8w08a1ika";
+      sha256 = "1zwq3gw5pwv2h6za3404q9shc4adf5zkvqprgxgxwvpnp32yqh99";
       type = "gem";
     };
-    version = "7.0.0";
+    version = "7.3.0";
   };
   sentry-ruby = {
     dependencies = [
@@ -3086,10 +3087,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06nvpib23l1xi5x2mi6am14ij7xvv1ssak20mlzrhnim47snyqg9";
+      sha256 = "197iv75csvqryw7nchp08209kbrqrrhzla5clf67g730ws1g15xh";
       type = "gem";
     };
-    version = "7.0.0";
+    version = "7.3.0";
   };
   shoulda-matchers = {
     dependencies = [ "activesupport" ];
@@ -3151,10 +3152,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14klzvf7gzzhv0a91c08i0qq5zgzkf3fvjvxcm3ss7iwhq3n726r";
+      sha256 = "118fdpg7h1ny1fz6kmiyz6gccvwmb23h6bhsi1hdpf7ib4byq8ia";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.3.2";
   };
   simpleidn = {
     groups = [ "default" ];
@@ -3175,10 +3176,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kfbrd4sgajhnjwhqpk1mb4h10whfx2h5kb0i3j35yd3280cf0kx";
+      sha256 = "0a1ixc7k4w431w7i1iwdwph57wmf3vajavpylg2ciy1j0v46wgp9";
       type = "gem";
     };
-    version = "2.0.7";
+    version = "2.0.9";
   };
   sprockets = {
     dependencies = [
@@ -3377,10 +3378,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hiwhnqpq271xqari6mg996fgjps42sffm9cpk6ljn8sd2srdp8c";
+      sha256 = "04xnl0zwpjjvxipd6rdnxkm11pfhbhhi3179yzv51nqi9dmacyjb";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.3.0";
   };
   unicode-emoji = {
     groups = [
@@ -3390,10 +3391,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03zqn207zypycbz5m9mn7ym763wgpk7hcqbkpx02wrbm1wank7ji";
+      sha256 = "1kp89lja8ii7l6f0bq5vdxq1p3kxr3a2qmmhdc38qdwh6akjzh0i";
       type = "gem";
     };
-    version = "4.2.0";
+    version = "4.3.0";
   };
   uri = {
     groups = [
@@ -3405,10 +3406,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ijpbj7mdrq7rhpq2kb51yykhrs2s54wfs6sm9z3icgz4y6sb7rp";
+      sha256 = "1yv9n69g99wldlx04q3my61jy5cf75z5xvd0n1465vxvxac2wac9";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "1.1.2";
   };
   useragent = {
     groups = [
@@ -3443,10 +3444,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1l17paljrcjdrvv0ida39msync07v3g1ij70cwsjw999gdc42cm7";
+      sha256 = "1zcdb8y8zhcwlz0m851vwmdx4kfxh1jyvf3ygrz7mdzvfnb0nhkh";
       type = "gem";
     };
-    version = "1.1.15";
+    version = "1.1.17";
   };
   warden = {
     dependencies = [ "rack" ];
@@ -3484,10 +3485,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03fmmb5ym51rby3asas3w5s31hik8mzwf2gvijbfdsqps83a53cd";
+      sha256 = "0010fp2iksh26x3iyh58r411lyj436hb3v9lmdp7x9iwy825g6hv";
       type = "gem";
     };
-    version = "3.26.4";
+    version = "3.36.0";
   };
   webrick = {
     groups = [ "default" ];
@@ -3521,20 +3522,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ij19k6034x0c4hw0ywa7wnk5s912r8aq0hhjss10d5z36q5dicp";
+      sha256 = "0xpm74rr517v5j7h3gs0qp9yh6i8yqjgg3pcibjfqivkk3ybf2g2";
       type = "gem";
     };
-    version = "0.8.2";
+    version = "0.9.2";
   };
   websocket-extensions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hc2g9qps8lmhibl5baa91b4qx8wqw872rgwagml78ydj8qacsqw";
+      sha256 = "12g5j493rhr7rr050l9jybmsimnz6vdnikm5my7dr2mahzvd1c3g";
       type = "gem";
     };
-    version = "0.1.5";
+    version = "0.2.0";
   };
   with_advisory_lock = {
     dependencies = [ "activerecord" ];
@@ -3647,10 +3648,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "142xrxc3r2l0185jzrn0r9zc6s9x7v87glrf78pi4mkan60y59q4";
+      sha256 = "0mz2v2ck4kmx0awf97kzdfgm14zlg1hjj579n9n5i787a3r12kip";
       type = "gem";
     };
-    version = "0.12.0";
+    version = "0.13.0";
   };
   zeitwerk = {
     groups = [
@@ -3672,9 +3673,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "084w64p55s3l2rmbs6x84qbclhi451n8n2limdj1mwrjidlidlsv";
+      sha256 = "0f5hz48y47h8gjkh880wc0cbkzr3wm56wnzvg303kn0qba2fbl50";
       type = "gem";
     };
-    version = "3.2.3";
+    version = "3.2.4";
   };
 }
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index abbab2bc35a1..61e8bb7edc95 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -33,15 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
   inherit (sources) version;
 
   # Use `applyPatches` here because bundix in the update script (see ./update.sh)
-  # needs to run on the already patched Gemfile and Gemfile.lock.
+  # needs to run on the already patched Gemfile and/or Gemfile.lock.
   # Only patches changing these two files should be here;
   # patches for other parts of the application should go directly into mkDerivation.
   src = applyPatches {
     src = unpatchedSource;
-    patches = [
-      # bundix and bundlerEnv fail with system-specific gems
-      ./0001-build-ffi-gem.diff
-    ];
     postPatch = ''
       substituteInPlace ./Gemfile \
         --replace-fail "ruby File.read('.ruby-version').strip" "ruby '>= 4.0.0'"
@@ -51,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Inspired by https://island94.org/2025/08/building-deterministic-reproducible-assets-with-sprockets
     # TODO: remove SprocketsGzipExt when dawarich is using sprockets 4.3.0+
-    ./0002-reproducible-assets.diff
+    ./0001-reproducible-assets.diff
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/da/dawarich/sources.json b/pkgs/by-name/da/dawarich/sources.json
index 671a8e0aeb81..796ecd5a66bb 100644
--- a/pkgs/by-name/da/dawarich/sources.json
+++ b/pkgs/by-name/da/dawarich/sources.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.24.0",
-  "hash": "sha256-b906XfhCV563gOaUuGn31NaaLkY7MaOoHKC4Kf+b4n8=",
+  "version": "1.25.0",
+  "hash": "sha256-TGaks3tYiDlSyhHJt2uZhkgMkv9QyQcBiucqXEUj3B0=",
   "npmHash": "sha256-6UEB+hAHELI5c3Yqq1P/qCyw9Lv8QBGNX+PCnOBm7A8="
 }
