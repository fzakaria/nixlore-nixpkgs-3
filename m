From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dawarich: 1.25.0 -> 1.26.1
Date: Mon, 21 Dec 2026 15:05:46 +0000
Message-ID: <605575.patch.908da6511785@nixpkgs.nixlore.dev>
In-Reply-To: <605575@nixpkgs.nixlore.dev>
References: <605575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605575/commits/908da65117859aed46e8b0ea1b1bd866017ca97d
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Freika/dawarich/releases/tag/1.26.0
https://github.com/Freika/dawarich/releases/tag/1.26.1
---
 nixos/tests/web-apps/dawarich.nix             |  13 +-
 .../da/dawarich/0001-reproducible-assets.diff |  11 +-
 pkgs/by-name/da/dawarich/gemset.nix           | 286 +++++++++---------
 pkgs/by-name/da/dawarich/package.nix          |   1 -
 pkgs/by-name/da/dawarich/sources.json         |   6 +-
 5 files changed, 164 insertions(+), 153 deletions(-)

diff --git a/nixos/tests/web-apps/dawarich.nix b/nixos/tests/web-apps/dawarich.nix
index 689aa83eb01a..6a5084af84e3 100644
--- a/nixos/tests/web-apps/dawarich.nix
+++ b/nixos/tests/web-apps/dawarich.nix
@@ -59,7 +59,7 @@
         };
     };
 
-  testScript = ''
+  testScript = /* py */ ''
     import json
 
     machine.wait_for_unit("dawarich.target")
@@ -70,6 +70,17 @@
     machine.fail("curl --fail http://127.0.0.1:3000/")
     machine.succeed("curl --fail http://localhost/")
 
+    # Create admin user via ruby console (http endpoint requires CSRF token)
+    machine.succeed("""
+      dawarich-rails runner "User.create!(
+        email: 'demo@dawarich.app',
+        password: 'safepassword',
+        password_confirmation: 'safepassword',
+        admin: true,
+        status: :active,
+        active_until: 100.years.from_now)"
+    """)
+
     # Get API key via ruby console
     api_key = machine.succeed("dawarich-rails runner \"puts User.find_by(email: 'demo@dawarich.app').api_key\"").strip().split("\n")[-1]
 
diff --git a/pkgs/by-name/da/dawarich/0001-reproducible-assets.diff b/pkgs/by-name/da/dawarich/0001-reproducible-assets.diff
index 9f9d4b478930..c2b700352168 100644
--- a/pkgs/by-name/da/dawarich/0001-reproducible-assets.diff
+++ b/pkgs/by-name/da/dawarich/0001-reproducible-assets.diff
@@ -3,7 +3,7 @@ new file mode 100644
 index 000000000..d5ebdad8d
 --- /dev/null
 +++ b/config/initializers/sprockets.rb
-@@ -0,0 +1,22 @@
+@@ -0,0 +1,13 @@
 +# frozen_string_literal: true
 +module SprocketsManifestExt
 +  def save
@@ -17,12 +17,3 @@ index 000000000..d5ebdad8d
 +
 +  Sprockets::Manifest.prepend self
 +end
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
index 838247ec2f50..a0bda24d449d 100644
--- a/pkgs/by-name/da/dawarich/gemset.nix
+++ b/pkgs/by-name/da/dawarich/gemset.nix
@@ -5,10 +5,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02a0yz97d12cf6wcj5r43ak57mhlcj4r84k5ma2g570046aga4kh";
+      sha256 = "10m9vhrwp4d67jwfz6lr949nmlggk68slriv4sa6lbrajyvpd4w1";
       type = "gem";
     };
-    version = "2.1.19";
+    version = "2.1.21";
   };
   actioncable = {
     dependencies = [
@@ -355,10 +355,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xp3x151zrjr1gz8m5x0i91gh5wsfkwm8byhalyq1i1yaqjsb5wg";
+      sha256 = "19ghxbra2qlb68knqrk4a8skm13ls8dmk7rqs13n2akv6r8spffw";
       type = "gem";
     };
-    version = "1.1310.0";
+    version = "1.1320.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -375,10 +375,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cnbqqvkqzp8daxfgfyw4cwjbcd5hg241l1v1rih9bnmzwkaslz6";
+      sha256 = "050kk741b4csn5973mflfzskl6z5wrw4h3c67cjqfj570y2b9m5y";
       type = "gem";
     };
-    version = "3.271.0";
+    version = "3.275.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -389,10 +389,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lw8ypfa5jh0pdqb6hgxnraybfp81ky6h2s8s25s5y9llky8dgnx";
+      sha256 = "0pk6d1ydhccl9crf8bfm3czsl7zfy0ib65n9lmf4sk140byd169w";
       type = "gem";
     };
-    version = "1.145.0";
+    version = "1.146.0";
   };
   aws-sdk-s3 = {
     dependencies = [
@@ -404,10 +404,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xgsp75fdi4acalflkxiyl48vs8sihwm7h1l006snz7bv3hnmxqn";
+      sha256 = "1i73n1pj2zl4bx78h9iii5ld71lyxhgla3zbsaylwc41bs1bgjai";
       type = "gem";
     };
-    version = "1.245.0";
+    version = "1.247.0";
   };
   aws-sigv4 = {
     dependencies = [ "aws-eventstream" ];
@@ -485,10 +485,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1drb6a74qfzdilyjfx6vhcmps4mj15h14zmw4k9y7xbbvbf4kmzh";
+      sha256 = "0pj040wjzqzrjhd4kjabfkfq8mvdw81s8vc9ngw2m0r0xinf8v7k";
       type = "gem";
     };
-    version = "1.26.2";
+    version = "1.27.0";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -500,10 +500,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01vyq7yn1g5psz4fm67y4l25sv3yi97scjf89cpq89a99qhybafg";
+      sha256 = "12j19z6yq4acga7g1qn4ih2bbx8zw5aj6b92f40r3ghiz5gd4f50";
       type = "gem";
     };
-    version = "8.1.0";
+    version = "8.1.1";
   };
   builder = {
     groups = [
@@ -585,10 +585,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "002v6abnhv31xni2nrs5a341922zadh19wyk754lrxgcknivp8hr";
+      sha256 = "1f6g5kdzv4b5m1dn0n46kb0kzp0cn3b69ncx1cn5alcv3a9sr2ng";
       type = "gem";
     };
-    version = "5.3.0";
+    version = "5.3.1";
   };
   chunky_png = {
     groups = [ "default" ];
@@ -671,10 +671,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zjfw8xs3zlqaa07s4m500x84i6437l9r9mk4dwqx7y5lb3la0bs";
+      sha256 = "1w86cc1ipz9hsdlrdba8pm4p1lqy0i8zqlq27bibqppdq96bfr92";
       type = "gem";
     };
-    version = "1.0.8";
+    version = "1.0.10";
   };
   cronex = {
     dependencies = [
@@ -719,10 +719,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "105m4y6iwannk0vmn43px6rh8mlczp1bispq6hsxksr49rf99b0q";
+      sha256 = "1l6bg3xdf4dmn63rglci7rk0bb5pydcka4npjf7lr31hckqz2xl6";
       type = "gem";
     };
-    version = "3.6.0";
+    version = "3.7.0";
   };
   debug = {
     dependencies = [
@@ -750,10 +750,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1djjx5332d1hdh9s782dyr0f9d4fr9rllzdcz2k0f8lz2730l2rf";
+      sha256 = "155q07qbrzxxiwa8wdzz25iifqynxdpylzq850mz188i327ln4lg";
       type = "gem";
     };
-    version = "1.11.1";
+    version = "1.11.2";
   };
   devise = {
     dependencies = [
@@ -839,15 +839,16 @@
     groups = [
       "default"
       "development"
+      "staging"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wrkl7yiix268s2md1h6wh91311w95ikd8fy8m5gx589npyxc00b";
+      sha256 = "06315ss5q40233kalvl1hphah4ajvi8w1k63k4ag8fppls350mpr";
       type = "gem";
     };
-    version = "2.2.3";
+    version = "2.3.0";
   };
   dry-initializer = {
     groups = [ "default" ];
@@ -859,17 +860,6 @@
     };
     version = "3.2.0";
   };
-  email_validator = {
-    dependencies = [ "activemodel" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0106y8xakq6frv2xc68zz76q2l2cqvhfjc7ji69yyypcbc4kicjs";
-      type = "gem";
-    };
-    version = "2.2.4";
-  };
   erb = {
     groups = [
       "default"
@@ -893,10 +883,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14pfj6zn0p1hxj6s6s0r7d424wap8zl9zxf89nj79y8fbg16vjn5";
+      sha256 = "0yq3a3ryyfcyy6mcvylsza7bjycfpd08z8dlkr8kckx8gndhdcr3";
       type = "gem";
     };
-    version = "6.0.7";
+    version = "6.1.0";
   };
   erubi = {
     groups = [
@@ -918,10 +908,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g785lz4z2k7jrdl7bnnjllzfrwpv9pyki94ngizj8cqfy83qzkc";
+      sha256 = "036j7h9xq2q3ym8pq08yvzafd2z5f2hr78m2r8jcn6c4csp5smdv";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.4.2";
   };
   factory_bot = {
     dependencies = [ "activesupport" ];
@@ -934,10 +924,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gpgcr5dfrq7hs3wafxaqrkx84zm2rlfwbwamd6p1d71mrfjjnff";
+      sha256 = "16i90j0pz29wx1xs8yj93r0pmrmlw2jxh0dl643917lkjypcbncw";
       type = "gem";
     };
-    version = "6.5.5";
+    version = "6.7.0";
   };
   factory_bot_rails = {
     dependencies = [
@@ -978,10 +968,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13r8mjqk8slscc8rxfhfrqglks131sb78ay4dklcafd7xm6ia247";
+      sha256 = "19k62rqyvcd8k1a4jxm8rjwsjlrzany0mpjrssaiv9ik5pzrw4k1";
       type = "gem";
     };
-    version = "2.15.1";
+    version = "2.16.0";
   };
   faraday-follow_redirects = {
     dependencies = [ "faraday" ];
@@ -1014,10 +1004,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h7crcdqddlds3kx0q3vsx3cm6s62psvfx98crasqnhrz2nwb1g4";
+      sha256 = "0zsg4s16q3ah4cknpn7ql9xjq6ax1w8s6p7ma62hml3rir7vynkv";
       type = "gem";
     };
-    version = "2.25.0";
+    version = "2.27.0";
   };
   ffi = {
     groups = [ "default" ];
@@ -1041,15 +1031,19 @@
     version = "3.13.0";
   };
   flipper = {
-    dependencies = [ "concurrent-ruby" ];
+    dependencies = [
+      "concurrent-ruby"
+      "logger"
+      "pstore"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "015kkhddkcjncqdv8mf8fd09ki4s44kyg6f5nqjvaq66brdxd9yw";
+      sha256 = "0pbzhh7aqsbkjnjff3ddj6qwz2qqxa7kj22yckywpbqgb1wccabl";
       type = "gem";
     };
-    version = "1.4.2";
+    version = "1.5.1";
   };
   flipper-active_record = {
     dependencies = [
@@ -1060,10 +1054,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lgw3pxpgb1j53l0ywmvia8w5l88kckgqf2m1dlrrma4iavsww5b";
+      sha256 = "1fglcbv1s5hrj1rjaycw2lm3rvds83n6swwqsj437k8i80ixz53j";
       type = "gem";
     };
-    version = "1.4.2";
+    version = "1.5.1";
   };
   flipper-ui = {
     dependencies = [
@@ -1078,10 +1072,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vhdahaig6jhp9njxi5626q2ac8n4yyvl314r3haaawjds4gvcnp";
+      sha256 = "05qq77siizf10v1hgvvpz9jc3y160fs6k3mllfjib123a1c0llay";
       type = "gem";
     };
-    version = "1.4.2";
+    version = "1.5.1";
   };
   foreman = {
     dependencies = [ "thor" ];
@@ -1103,10 +1097,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0phfqbch9pll4cny2c5ipna9nb3bnzc0v3mz1i0bsqxjipr2ngv4";
+      sha256 = "0zpkfvasg8vl33j41bgbr3ia30hjf870cifz95vbcjx5hp6aj4g3";
       type = "gem";
     };
-    version = "1.12.2";
+    version = "1.14.0";
   };
   geocoder = {
     dependencies = [
@@ -1130,10 +1124,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09zl0rkskfq0cwfrk9ypjvflvzanfg3xbhh1slaa1myry7xi4zq3";
+      sha256 = "18z45lcmpsv2sgsk22gcm90y6zliv0r11drq9axgwr875yqxsf1b";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.5.0";
   };
   google-id-token = {
     dependencies = [ "jwt" ];
@@ -1190,10 +1184,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0w1qrab701d3a63aj2qavwc2fpcqmkzzh1w2x93c88zkjqc4frn2";
+      sha256 = "0wid6cb8y13i47hamc1ayk8l722jgnddxhxv3y8y7hlma5ij4yim";
       type = "gem";
     };
-    version = "5.1.0";
+    version = "5.2.0";
   };
   httparty = {
     dependencies = [
@@ -1205,10 +1199,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lh0bbdpq5axqblwsw5qqdk43sd6zkfl0qg56kcbzmbhr8lwz5aw";
+      sha256 = "1i8xii2njchdsdw43b0fi657r3n8f4dbdj2gsrvy18zrcsvq8krm";
       type = "gem";
     };
-    version = "0.24.3";
+    version = "0.25.1";
   };
   i18n = {
     dependencies = [ "concurrent-ruby" ];
@@ -1275,10 +1269,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1m8lcj26n7qchw21iaafk96mzsqj8b6kjnr455k430269jzrppc3";
+      sha256 = "1hdrwkqiw0ajligk4fkc5p9xsyy7rkcmmbm5s1n6ddiacbhsxx0x";
       type = "gem";
     };
-    version = "0.9.5";
+    version = "0.9.6";
   };
   irb = {
     dependencies = [
@@ -1319,10 +1313,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cdw9vw2qly7q7r41s7phnac264rbsdqgj4l0h4nqgbjb157g393";
+      sha256 = "19vcswhj7x2p14v2gn2xkdd9spf6c87kfr3d2nqpdmizpw8pn5dw";
       type = "gem";
     };
-    version = "1.6.2";
+    version = "1.7.0";
   };
   json = {
     groups = [
@@ -1334,10 +1328,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n1v9rhb19cnf1a89s6yvvhw394jy8qnqx9sg8bn12g5zpwcrrrw";
+      sha256 = "02ja1wra7mhdf703jlm6jy23yhpn6cd8v3cfirrgghyni3bmdkwl";
       type = "gem";
     };
-    version = "3.1.0";
+    version = "3.3.0";
   };
   json-jwt = {
     dependencies = [
@@ -1358,19 +1352,23 @@
     version = "1.17.2";
   };
   json-schema = {
-    dependencies = [ "addressable" ];
+    dependencies = [
+      "addressable"
+      "bigdecimal"
+    ];
     groups = [
       "default"
       "development"
+      "staging"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1abl1a92zv9xxw3xb3hrzjpk8xiz2hp54lqmj6a2b900qs11mxxy";
+      sha256 = "1wxxilfijidxfsv51smfbbif3cgf1fardc4z2pyqnd3jsw9n3gy0";
       type = "gem";
     };
-    version = "5.0.1";
+    version = "6.2.1";
   };
   json_schemer = {
     dependencies = [
@@ -1394,10 +1392,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ip59r7z8mjwy1rq0pp53kxhvkjb5d942rpn7hiliha1qgxk9k24";
+      sha256 = "0rmbfyvl6xg31kyvkgpxh5bc80qvf8j7737gqlkpjasb48f238z1";
       type = "gem";
     };
-    version = "3.3.0";
+    version = "3.4.0";
   };
   kaminari = {
     dependencies = [
@@ -1564,10 +1562,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h2cgkpzkh3dd0flnnwfq6f3nl2b1zff9lvqz8xs853ssv5kq23i";
+      sha256 = "0nscas3a4mmrp1rc07cdjlbbpb2rydkindmbj3v3z5y1viyspmd0";
       type = "gem";
     };
-    version = "0.4.2";
+    version = "0.4.3";
   };
   mcp = {
     dependencies = [ "json_schemer" ];
@@ -1575,10 +1573,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00v5nvkwlj2lrv8ynpys03zmliz4pdslqlp092k39m7llcnrk13k";
+      sha256 = "04j0xmcxbq14wf3bqjybkh4rb125j7mkc8yv4br7ck8vvbjsyf9h";
       type = "gem";
     };
-    version = "1.11.0";
+    version = "1.13.1";
   };
   method_source = {
     groups = [
@@ -1655,10 +1653,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pb1g1y3dsiahavspyzkdy39j4q377009f6ix0bh1ag4nqw43l0z";
+      sha256 = "13pabgwf4qd5qn4sl7ci15g5ql038n5z0psip9xabnsbypm32m94";
       type = "gem";
     };
-    version = "1.15.0";
+    version = "1.21.2";
   };
   multi_xml = {
     dependencies = [ "bigdecimal" ];
@@ -1680,10 +1678,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09vwk1kab811q2qyk9yh9imc6naz22zzfarzqirljwh5gbizcbqs";
+      sha256 = "1gyc03nfzrf1h60mkw12a7xvicjgv1ak6xwvshipknf1aa7qyb45";
       type = "gem";
     };
-    version = "0.10.0";
+    version = "0.11.0";
   };
   net-imap = {
     dependencies = [
@@ -1694,10 +1692,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ngnmjc7vc4k06dyapgid2gxc4si6yr092sidfps6r3v49ibnc7b";
+      sha256 = "1g2h17q3qv2dp43z5iz3axgsfvkhnpgks5j0wdpipl4zczmc2whr";
       type = "gem";
     };
-    version = "0.6.8";
+    version = "0.6.9";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -1804,10 +1802,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1728cq1y9wnkd80n061d7rycwnpcxzkqgnib1nb4w793z4n0r5cr";
+      sha256 = "07ffv22c10gk05plsaq63jnjxv32q15mqahd3354m8gs3rzyj6n7";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "2.4.3";
   };
   omniauth-github = {
     dependencies = [
@@ -1848,10 +1846,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s7yagqmzzqcr5l1rrb4bdjf7g2k2jf5pk0lw5y81489sbczc5gd";
+      sha256 = "18yjm278pfnrrywm7q8s1pq2dy2dhsbb8rqwc9p710vcljx5a01z";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "1.10.1";
   };
   omniauth-rails_csrf_protection = {
     dependencies = [
@@ -1871,21 +1869,21 @@
     dependencies = [
       "omniauth"
       "openid_connect"
+      "ostruct"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "099xg7s6450wlfzs77mbdx78g3dp0glx5q6f44i78akf7283hbqz";
+      sha256 = "1jw8xmzwb078xzviyjhd520hhdgdhgjg8f4cnq90pdrm351axx98";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.8.2";
   };
   openid_connect = {
     dependencies = [
       "activemodel"
       "attr_required"
-      "email_validator"
       "faraday"
       "faraday-follow_redirects"
       "json-jwt"
@@ -1900,10 +1898,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10i13cn40jiiw8lslkv7bj1isinnwbmzlk6msgiph3gqry08702x";
+      sha256 = "1i1rksidmf0aj0z6y89mhyp3fadf4xgpx0znwfc7g470vj7gz6k5";
       type = "gem";
     };
-    version = "2.3.1";
+    version = "2.5.0";
   };
   optimist = {
     groups = [
@@ -2004,10 +2002,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yval9rdbc0p01dmf8zwm953w1hk0ggdp1pgr7a87s442983ddgp";
+      sha256 = "0hhglz159vwq02ccc02a8c6n77q8g0l5d6i84cqlnmb738rxyfp0";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "1.7.1";
   };
   posthog-rails = {
     dependencies = [
@@ -2018,10 +2016,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18ck04xv985n268d9d2k2lgzim8sbhivrykkm6mwlfzfrmpvzv8d";
+      sha256 = "07hr8jfxs8pqbz25hd7xpa6b83ywvd7dxz9jc1ymcqm8sq0crwkk";
       type = "gem";
     };
-    version = "3.26.6";
+    version = "3.28.5";
   };
   posthog-ruby = {
     dependencies = [ "concurrent-ruby" ];
@@ -2029,10 +2027,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y58xyipfnj2aqn3wr8730ddx29llribfa133kz4misvqv49aj1b";
+      sha256 = "0xa1y4xwc61kkaa37asmdnsfzas7n8q9c388l423gd0sf5f9d72z";
       type = "gem";
     };
-    version = "3.34.3";
+    version = "3.46.1";
   };
   pp = {
     dependencies = [ "prettyprint" ];
@@ -2114,10 +2112,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wq1fqa52h90hynqcbwf35iydnv4fl03y4pvj0rii4qfx9npq2hw";
+      sha256 = "1lrsipri53dqk0p6lnfxmanjnxa74fqd6nb70c9sw9w6ziyg04hs";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "2.3.0";
   };
   prometheus-client = {
     dependencies = [ "base64" ];
@@ -2145,10 +2143,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kh5nv8v74k1ccy6gc7nd04aaf1cjkbk7g8pwy2izvcqaq36jv6p";
+      sha256 = "1k5ck0mfd3mkmg7d7vi2x9z53spmbhnqkln6xr5w6bbzdv484bfr";
       type = "gem";
     };
-    version = "0.16.0";
+    version = "0.16.1";
   };
   pry-byebug = {
     dependencies = [
@@ -2182,6 +2180,16 @@
     };
     version = "0.3.11";
   };
+  pstore = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0agqg0p9ipg3hkxjmsyz4j8lmjn53z8f3rfxhwsrpff8rmbqv24p";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
   public_suffix = {
     groups = [
       "default"
@@ -2192,10 +2200,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08znfv30pxmdkjyihvbjqbvv874dj3nybmmyscl958dy3f7v12qs";
+      sha256 = "1fcxszrshl6qw1jgdfk0yf5yrg34ri8gjacznz9ixrshqqbyjp06";
       type = "gem";
     };
-    version = "7.0.5";
+    version = "7.1.0";
   };
   puma = {
     dependencies = [ "nio4r" ];
@@ -2203,10 +2211,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p7fdhxg6kgxgnn389dw12z3xm5m74wp06yimdg1gl54r4s9lv9s";
+      sha256 = "1plgkz6jsf9ilmlqayi2y732wwbg33n65gkc70zcmzmxidhs0v93";
       type = "gem";
     };
-    version = "8.1.2";
+    version = "8.2.0";
   };
   pundit = {
     dependencies = [ "activesupport" ];
@@ -2224,10 +2232,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10m8bln9d00dwzjil1k42i5r7l82x25ysbi45fwyv4932zsrzynl";
+      sha256 = "02j4fyc9qljz0db8s5j1117xlnqa5r6n705m7bgq972gr1xqm69z";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.5.0";
   };
   racc = {
     groups = [
@@ -2545,10 +2553,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x067q8cdam4kv5dc09iq2nzca8qm2kdl0dr22gc0ny0vj3bixsi";
+      sha256 = "1q4y9knjhgklkhrv30xy8b55c25ifdbm8izw3wjrjddi20xvklmq";
       type = "gem";
     };
-    version = "4.2.0";
+    version = "4.3.0";
   };
   rdoc = {
     dependencies = [
@@ -2603,10 +2611,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xgxcc17p8h96ns37y4gvjwf4pb5bv90zxa16615lyg644mcn838";
+      sha256 = "0kdcn9zr484bq3qw6yd26mca9ms2ihvgn1q1ycdxfk5inh9mkwpl";
       type = "gem";
     };
-    version = "0.31.0";
+    version = "0.32.0";
   };
   regexp_parser = {
     groups = [
@@ -2667,10 +2675,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qfjxabqpcmmnp12frydip5y4l8vdx0riy4vfnndmcjsjx6h8vb2";
+      sha256 = "0jdqpagnjvjj1y5qyqqfir2kkwp3x3qvjj6znc1f7a3fskyy21xa";
       type = "gem";
     };
-    version = "0.7.2";
+    version = "0.8.2";
   };
   resolv-replace = {
     dependencies = [ "resolv" ];
@@ -2705,10 +2713,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hninnbvqd2pn40h863lbrn9p11gvdxp928izkag5ysx8b1s5q0r";
+      sha256 = "060nyfw48r356h804l27l4idallm5qmjj0ayfa3f7ggnrh76ckxm";
       type = "gem";
     };
-    version = "3.4.4";
+    version = "3.4.7";
   };
   rgeo = {
     groups = [ "default" ];
@@ -2753,10 +2761,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0m48hv6wpmmm6cjr6q92q78h1i610riml19k5h1dil2yws3h1m3m";
+      sha256 = "1wj9xm15l6ycl07jgjjp9wn41w1b8crn4kiq1x1rnwm5zl6qxpp2";
       type = "gem";
     };
-    version = "6.3.0";
+    version = "6.4.0";
   };
   rqrcode = {
     dependencies = [
@@ -2942,10 +2950,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xigcyc13kn6lc0gs59m2zw5p7y508bqm1jgacx1rsg88sngwxzx";
+      sha256 = "1126wzrh9i5zi3443pz45v18a9ya8208911gnkx1vqkzs4l5cryb";
       type = "gem";
     };
-    version = "1.92.3";
+    version = "1.93.0";
   };
   rubocop-ast = {
     dependencies = [
@@ -2961,10 +2969,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x6mrbfs8x8qz1abnpczb4wgam0g110r6by7whm51ml5hk988y82";
+      sha256 = "1h88a3fy6xn897z85jrl7ghvim5x50mqzdqvbf83wnafqpgcmxqi";
       type = "gem";
     };
-    version = "1.53.0";
+    version = "1.54.0";
   };
   rubocop-rails = {
     dependencies = [
@@ -3014,10 +3022,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
+      sha256 = "17jyr03d0j1vy15dfp6bg048g05w85pywanz1q62jal2k3va0fj8";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   sanitize = {
     dependencies = [
@@ -3028,10 +3036,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15vvlwryigvzndh24r8ac2yr837pw1gfz2nd9kd45vk97z54mhc4";
+      sha256 = "0mnq6m3ywr592b4dblks8k6wxg395lygfnirxg8zizxjzjbg5bhz";
       type = "gem";
     };
-    version = "7.0.2";
+    version = "7.0.4";
   };
   securerandom = {
     groups = [
@@ -3058,10 +3066,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13a19zsbbg72wmyxkc2ahfmqjlrcfkvzh8mgyamj1pk6ldnaa6i1";
+      sha256 = "093iyi1brnxnabh0abwwbqpfy2y8j1q0fm77n0sgn1lfhvyb6vma";
       type = "gem";
     };
-    version = "4.53.0";
+    version = "4.55.0";
   };
   sentry-rails = {
     dependencies = [
@@ -3184,16 +3192,17 @@
   sprockets = {
     dependencies = [
       "concurrent-ruby"
+      "logger"
       "rack"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15rzfzd9dca4v0mr0bbhsbwhygl0k9l24iqqlx0fijig5zfi66wm";
+      sha256 = "1171z5fzrhwsyd32ikj8bq6acrk8c7yg1zmyg9fdw5h9mpnnbmpv";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.4.1";
   };
   sprockets-rails = {
     dependencies = [
@@ -3271,10 +3280,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09y40d93pi8s5yp076yzj5sf1vjifq0a4mrlmx379ggi8p6bfks6";
+      sha256 = "07jb7knbm6rl3bjd3kkl1njjyv6a5iwm55j33szbysx3wd3mdpg0";
       type = "gem";
     };
-    version = "3.4.17";
+    version = "3.4.19";
   };
   thor = {
     groups = [
@@ -3406,10 +3415,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yv9n69g99wldlx04q3my61jy5cf75z5xvd0n1465vxvxac2wac9";
+      sha256 = "1g7irr0anbz730fjwycnkbraj8lzck408ri8rbkhw2307a96z63v";
       type = "gem";
     };
-    version = "1.1.2";
+    version = "1.1.3";
   };
   useragent = {
     groups = [
@@ -3479,16 +3488,17 @@
     dependencies = [
       "addressable"
       "crack"
+      "diff-lcs"
       "hashdiff"
     ];
     groups = [ "test" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0010fp2iksh26x3iyh58r411lyj436hb3v9lmdp7x9iwy825g6hv";
+      sha256 = "05xcbap81rjsam0p7lz24s7wl90lcxz6mhl0c7p5vn37p67r5myl";
       type = "gem";
     };
-    version = "3.36.0";
+    version = "5.1.0";
   };
   webrick = {
     groups = [ "default" ];
@@ -3532,10 +3542,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12g5j493rhr7rr050l9jybmsimnz6vdnikm5my7dr2mahzvd1c3g";
+      sha256 = "0lh79xskkg4bhi4mmlw154darg8am7k9wzp6cjsr90i1g6ysm4hl";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.3.0";
   };
   with_advisory_lock = {
     dependencies = [ "activerecord" ];
@@ -3673,9 +3683,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0f5hz48y47h8gjkh880wc0cbkzr3wm56wnzvg303kn0qba2fbl50";
+      sha256 = "072h6k352zx67iax0zx203n8xzwkxfhzl4nbw609ni2815qvs3ix";
       type = "gem";
     };
-    version = "3.2.4";
+    version = "3.3.1";
   };
 }
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 61e8bb7edc95..b349a9561d0f 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     # Inspired by https://island94.org/2025/08/building-deterministic-reproducible-assets-with-sprockets
-    # TODO: remove SprocketsGzipExt when dawarich is using sprockets 4.3.0+
     ./0001-reproducible-assets.diff
   ];
 
diff --git a/pkgs/by-name/da/dawarich/sources.json b/pkgs/by-name/da/dawarich/sources.json
index 796ecd5a66bb..7d47379f1299 100644
--- a/pkgs/by-name/da/dawarich/sources.json
+++ b/pkgs/by-name/da/dawarich/sources.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.25.0",
-  "hash": "sha256-TGaks3tYiDlSyhHJt2uZhkgMkv9QyQcBiucqXEUj3B0=",
-  "npmHash": "sha256-6UEB+hAHELI5c3Yqq1P/qCyw9Lv8QBGNX+PCnOBm7A8="
+  "version": "1.26.1",
+  "hash": "sha256-z+06buLHqG0/7B6gooFLX3uv8SsJZ0EuZzsWST72Ha8=",
+  "npmHash": "sha256-byxGNsn7cQbQ84vTy2wMMjsW4WBQOpowkfuLsTEZKmM="
 }
