From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rubyPackages: update gems for ruby 4.1 compatibility
Date: Wed, 21 Oct 2026 12:10:40 +0000
Message-ID: <576805.patch.f3c666963a16@nixpkgs.nixlore.dev>
In-Reply-To: <576805@nixpkgs.nixlore.dev>
References: <576805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576805/commits/f3c666963a162f10e392b7a2886d99941ca9509b
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

byebug: 12.0.0 -> 13.0.0
curb: 1.2.2 -> 1.6.0
digest-sha3: 1.0.2 -> 1.1.0
gpgme: 2.0.25 -> 2.1.2
http_parser.rb: 0.8.0 -> 0.8.1
iconv: 1.1.0 -> 1.1.1
libxml-ruby: 5.0.5 -> 6.0.0
ncursesw: 1.4.13 -> 1.4.16
patron: 0.13.4 -> 1.3.0
pry-byebug: 3.11.0 -> 3.12.0
rugged: 1.9.0 -> 1.9.8

digest-sha3 and iconv still fail to build with ruby 4.1.
---
 pkgs/top-level/ruby-packages.nix | 45 ++++++++++++++++----------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index dfb27a7e564d..c19bda238c6c 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -343,14 +343,15 @@
     version = "3.3.0";
   };
   byebug = {
+    dependencies = [ "reline" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07hsr9zzl2mvf5gk65va4smdizlk9rsiz8wwxik0p96cj79518fl";
+      sha256 = "0pg05blj56sxdxq9d54386y9rlvj36vl95x21x9clh8rfpz3w9nj";
       type = "gem";
     };
-    version = "12.0.0";
+    version = "13.0.0";
   };
   cairo = {
     dependencies = [
@@ -975,10 +976,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ixcdcdiw13r5lgi313ysvpa8ijw55b592wanpnjns5xa2ncrsv4";
+      sha256 = "0m798krimxb5dsg2q020ci9761a4sidmb8nm799gn1s2qd9zy6cv";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.6.0";
   };
   curses = {
     groups = [ "default" ];
@@ -1081,10 +1082,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x8fcwqn6b1l227w38l4hy6i28cpbfbp2yrmklgfy8nb7hq2k1gk";
+      sha256 = "135a8r9nq10wlzbjm74dflls67y9iiwp04aj1089ablbmvbiiq41";
       type = "gem";
     };
-    version = "1.0.2";
+    version = "1.1.0";
   };
   dip = {
     dependencies = [
@@ -1695,10 +1696,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0d6whkyc63056nkaxsr86ygi9razbzr50qgbbla161bj525l0hlj";
+      sha256 = "141pyr9ffrmk1y5in0fbk8ycr78j6rw5x2nf8nxnifqh67w26ccq";
       type = "gem";
     };
-    version = "2.0.25";
+    version = "2.1.2";
   };
   gtk3 = {
     dependencies = [
@@ -1856,10 +1857,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gj4fmls0mf52dlr928gaq0c0cb0m3aqa9kaa6l0ikl2zbqk42as";
+      sha256 = "0yh924g697spcv4hfigyxgidhyy6a7b9007rnac57airbcadzs4s";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.8.1";
   };
   httpclient = {
     dependencies = [ "mutex_m" ];
@@ -1888,10 +1889,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s10cwzm54vps35bqadgyksc7i0zkdaxjry8kkz6w65aag7dkmwa";
+      sha256 = "039md3wq0hb6zigqgb8y2p9h0dqdz5ig47ndyhc3mvfic3hbkhka";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.1.1";
   };
   idn-ruby = {
     groups = [ "default" ];
@@ -2663,10 +2664,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16jfgrgb3ys7lk4b7m6s5kg3jdd5w976k6hmf1fmbpw254ahgg7i";
+      sha256 = "1i6sm561mc70p7ykczg6gcmw6znn1h8w3zcm14fmkvld066lbnd9";
       type = "gem";
     };
-    version = "5.0.5";
+    version = "6.0.0";
   };
   link-header-parser = {
     groups = [ "default" ];
@@ -3026,10 +3027,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x06374njjl4xfxwkp6nq71akhazmqp9fyhkgxf6gac81p5wwdk6";
+      sha256 = "1clzrrjh0s9skjmwgrvdgz979nva2jwcv26wwxhvwri8qzbwk42b";
       type = "gem";
     };
-    version = "1.4.13";
+    version = "1.4.16";
   };
   net-http = {
     dependencies = [ "uri" ];
@@ -3354,10 +3355,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "029vmc5kbhd9qmq3v2nz7yjhm5xy34gaf69g3ra751q29903gbn4";
+      sha256 = "192hmbw7p3qlklm1b422cv7b96rrzzjpgza7xmbqlzrn4ylpq1cn";
       type = "gem";
     };
-    version = "0.13.4";
+    version = "1.3.0";
   };
   pcaprub = {
     groups = [ "default" ];
@@ -3503,10 +3504,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wpa3jd46h44rjz3hjwl5c0zfx3jav4a64nm8h0g1iwv61yvn2hb";
+      sha256 = "1dyi2dr5zp08s4bp9ik44v84wc0kdvinmcy7six0lfd8x150jkjr";
       type = "gem";
     };
-    version = "3.11.0";
+    version = "3.12.0";
   };
   pry-doc = {
     dependencies = [
@@ -4288,10 +4289,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b7gcf6pxg4x607bica68dbz22b4kch33yi0ils6x3c8ql9akakz";
+      sha256 = "0kaacnimxz55cn8mhpl37frxkq68jasplma9zmc0xvrwv78p3k1m";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "1.9.8";
   };
   safe_yaml = {
     groups = [ "default" ];
