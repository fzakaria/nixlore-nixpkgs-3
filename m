From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] elpa-packages: 2016-07-27
Date: Thu, 28 Jul 2016 00:04:16 +0000
Message-ID: <17324.patch.b391a3d47ab8@nixpkgs.nixlore.dev>
In-Reply-To: <17324@nixpkgs.nixlore.dev>
References: <17324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17324/commits/b391a3d47ab85ae35097d98255b20d3f74ea656f
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/elpa-generated.nix    | 175 ++++++++++++------
 1 file changed, 114 insertions(+), 61 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/elpa-generated.nix b/pkgs/applications/editors/emacs-modes/elpa-generated.nix
index 8f829b8fdf77..736826fcc9d8 100644
--- a/pkgs/applications/editors/emacs-modes/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs-modes/elpa-generated.nix
@@ -95,10 +95,10 @@
     ahungry-theme = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
     elpaBuild {
         pname = "ahungry-theme";
-        version = "1.2.0";
+        version = "1.3.0";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/ahungry-theme-1.2.0.tar";
-          sha256 = "04z9d8xszgsl6p02gf3yixgj8kwwb6rfc6bq1b3sz95n3v9wmg9d";
+          url = "https://elpa.gnu.org/packages/ahungry-theme-1.3.0.tar";
+          sha256 = "1p2zaq0s4bbl5cx6wyab24wamw7m0mysb0v47dqjmnvfc25z84rq";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -175,10 +175,10 @@
       }) {};
     auctex = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "auctex";
-        version = "11.89.3";
+        version = "11.89.4";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/auctex-11.89.3.tar";
-          sha256 = "16yjalh8qf1m3zgwxf1h3dkjq7hkb9895g2lb6ajwjfn02yiav80";
+          url = "https://elpa.gnu.org/packages/auctex-11.89.4.tar";
+          sha256 = "06dxj9wflwgzy88vk47pdk6xln4f63cab7s73ynwp2bdqjs99f5b";
         };
         packageRequires = [];
         meta = {
@@ -228,10 +228,10 @@
       }) {};
     beacon = callPackage ({ elpaBuild, fetchurl, lib, seq }: elpaBuild {
         pname = "beacon";
-        version = "1.3.0";
+        version = "1.3.1";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/beacon-1.3.0.el";
-          sha256 = "00hab8w01p43iscpr0hh1s2w80ara2y8d5ccz37i2nl54gj8lpw3";
+          url = "https://elpa.gnu.org/packages/beacon-1.3.1.el";
+          sha256 = "19dw9650kk4rch2qpp42wdq9687m3svj1addbp3yz4dijy7lx2mj";
         };
         packageRequires = [ seq ];
         meta = {
@@ -282,10 +282,10 @@
       }) {};
     cl-generic = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "cl-generic";
-        version = "0.2";
+        version = "0.3";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/cl-generic-0.2.el";
-          sha256 = "0b2y114f14fdlk5hkb0fvdbv6pqm9ifw0vwzri1vqp1xq1l1f9p3";
+          url = "https://elpa.gnu.org/packages/cl-generic-0.3.el";
+          sha256 = "0vb338bhjpsnrf60qgxny4z5rjrnifahnrv9axd4shay89d894zq";
         };
         packageRequires = [];
         meta = {
@@ -319,13 +319,26 @@
           license = lib.licenses.free;
         };
       }) {};
+    compact-docstrings = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
+        pname = "compact-docstrings";
+        version = "0.1";
+        src = fetchurl {
+          url = "https://elpa.gnu.org/packages/compact-docstrings-0.1.el";
+          sha256 = "1qmxn1i07nnzfckl06lg3xpvccx2hjgpypgc9v4pdihjfdwnifm5";
+        };
+        packageRequires = [];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/compact-docstrings.html";
+          license = lib.licenses.free;
+        };
+      }) {};
     company = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
     elpaBuild {
         pname = "company";
-        version = "0.8.12";
+        version = "0.9.0";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/company-0.8.12.tar";
-          sha256 = "1r7q813rjs4dgknsfqi354ahsvk8k4ld4xh1fkp8lbxb13da6gqx";
+          url = "https://elpa.gnu.org/packages/company-0.9.0.tar";
+          sha256 = "1d090j1xv97nbxzz0iq4gmzjijggm8wsd0y1zfsa8syrq8qa0ajs";
         };
         packageRequires = [ cl-lib emacs ];
         meta = {
@@ -361,15 +374,15 @@
           license = lib.licenses.free;
         };
       }) {};
-    context-coloring = callPackage ({ elpaBuild, emacs, fetchurl, js2-mode, lib }:
+    context-coloring = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
     elpaBuild {
         pname = "context-coloring";
-        version = "7.2.1";
+        version = "8.0.1";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/context-coloring-7.2.1.el";
-          sha256 = "1lh2p3fsym73h0dcj1gqg1xsw3lcikmcskbx8y3j0ds30l4xs13d";
+          url = "https://elpa.gnu.org/packages/context-coloring-8.0.1.tar";
+          sha256 = "0c7sb8dzx6f40hz2l6zicc0shpxj3vzsmvdxzx65c4vgvr462js2";
         };
-        packageRequires = [ emacs js2-mode ];
+        packageRequires = [ emacs ];
         meta = {
           homepage = "https://elpa.gnu.org/packages/context-coloring.html";
           license = lib.licenses.free;
@@ -401,6 +414,19 @@
           license = lib.licenses.free;
         };
       }) {};
+    cycle-quotes = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
+        pname = "cycle-quotes";
+        version = "0.1";
+        src = fetchurl {
+          url = "https://elpa.gnu.org/packages/cycle-quotes-0.1.tar";
+          sha256 = "0aa6ykblgb6anqmi4qxakbvyrq9v02skgayhfb2qddffiww404ka";
+        };
+        packageRequires = [];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/cycle-quotes.html";
+          license = lib.licenses.free;
+        };
+      }) {};
     darkroom = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
     elpaBuild {
         pname = "darkroom";
@@ -445,10 +471,10 @@
     debbugs = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib, soap-client }:
     elpaBuild {
         pname = "debbugs";
-        version = "0.9.5";
+        version = "0.9.7";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/debbugs-0.9.5.tar";
-          sha256 = "1m23rghdykx1fvji6in0xp0bxhjcf7ynm14nl4fhiki2nhhwczxh";
+          url = "https://elpa.gnu.org/packages/debbugs-0.9.7.tar";
+          sha256 = "07w73if4lmh23ih2v3p0197f781002dywd5fzdbmr4hcqvvi97qq";
         };
         packageRequires = [ cl-lib soap-client ];
         meta = {
@@ -456,6 +482,19 @@
           license = lib.licenses.free;
         };
       }) {};
+    delight = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
+        pname = "delight";
+        version = "1.5";
+        src = fetchurl {
+          url = "https://elpa.gnu.org/packages/delight-1.5.el";
+          sha256 = "0kzlvzwmn6zj0874086q2xw0pclyi7wlkq48zh2lkd2796xm8vw7";
+        };
+        packageRequires = [];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/delight.html";
+          license = lib.licenses.free;
+        };
+      }) {};
     dict-tree = callPackage ({ elpaBuild, fetchurl, heap, lib, tNFA, trie }:
     elpaBuild {
         pname = "dict-tree";
@@ -473,10 +512,10 @@
     diff-hl = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
     elpaBuild {
         pname = "diff-hl";
-        version = "1.8.3";
+        version = "1.8.4";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/diff-hl-1.8.3.tar";
-          sha256 = "1i3ngx5gmjl1a15y6d0xmcgdimn7ghrqkbzqisz4ra3dgwbbb3f9";
+          url = "https://elpa.gnu.org/packages/diff-hl-1.8.4.tar";
+          sha256 = "0axhidc3cym7a2x4rpxf4745qss9s9ajyg4s9h5b4zn7v7fyp71n";
         };
         packageRequires = [ cl-lib ];
         meta = {
@@ -566,10 +605,10 @@
       }) {};
     el-search = callPackage ({ elpaBuild, emacs, fetchurl, lib }: elpaBuild {
         pname = "el-search";
-        version = "0.2";
+        version = "0.2.1";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/el-search-0.2.el";
-          sha256 = "1ps4p79xrvsdys9yh1wyk4zdly6c55agbqa6f8q3xkwc9sva9lw9";
+          url = "https://elpa.gnu.org/packages/el-search-0.2.1.el";
+          sha256 = "1ralag6a4752mqbsz92prd1f75380q5f7j4k3ajhv66krhd1w0k6";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -646,10 +685,10 @@
     excorporate = callPackage ({ elpaBuild, emacs, fetchurl, fsm, lib, soap-client, url-http-ntlm }:
     elpaBuild {
         pname = "excorporate";
-        version = "0.7.3";
+        version = "0.7.5";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/excorporate-0.7.3.tar";
-          sha256 = "053pcqv5gcwnl57kcxsm3v60nmi5sm4myjca2xqraldp27k6qd1q";
+          url = "https://elpa.gnu.org/packages/excorporate-0.7.5.tar";
+          sha256 = "0w828zv8968ryphhi1zaizrs6fnxkgxdwjlhpriyc9129qnwx0cg";
         };
         packageRequires = [ emacs fsm soap-client url-http-ntlm ];
         meta = {
@@ -659,10 +698,10 @@
       }) {};
     exwm = callPackage ({ elpaBuild, fetchurl, lib, xelb }: elpaBuild {
         pname = "exwm";
-        version = "0.4";
+        version = "0.6";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/exwm-0.4.tar";
-          sha256 = "1qlplx88mk8c5sahlymxxh46bzf6bxnsqk92wliv5ji4ai5373fb";
+          url = "https://elpa.gnu.org/packages/exwm-0.6.tar";
+          sha256 = "0fxkhpc87wd7crzwwj9r5r3s07pznsphk4hi8jinx91641szi1px";
         };
         packageRequires = [ xelb ];
         meta = {
@@ -701,10 +740,10 @@
     fsm = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
     elpaBuild {
         pname = "fsm";
-        version = "0.2";
+        version = "0.2.1";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/fsm-0.2.el";
-          sha256 = "1kh1r5by1q2x8bbg0z2jzmb5i6blvlf105mavrnbcxa6ghbiz6iy";
+          url = "https://elpa.gnu.org/packages/fsm-0.2.1.el";
+          sha256 = "1jyxyqdbfl8nv7c50q0sg3w5p7whp1sqgi7w921k5hfar4d11qqp";
         };
         packageRequires = [ cl-lib emacs ];
         meta = {
@@ -876,10 +915,10 @@
     js2-mode = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
     elpaBuild {
         pname = "js2-mode";
-        version = "20150909";
+        version = "20160623";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/js2-mode-20150909.tar";
-          sha256 = "1ha696jl9k1325r3xlr11rx6lmd545p42f8biw4hb0q1zsr2306h";
+          url = "https://elpa.gnu.org/packages/js2-mode-20160623.tar";
+          sha256 = "057djy6amda8kyprkb3v733d21nlmq5fgfazi65fywlfwyq1adxs";
         };
         packageRequires = [ cl-lib emacs ];
         meta = {
@@ -1123,6 +1162,19 @@
           license = lib.licenses.free;
         };
       }) {};
+    myers = callPackage ({ elpaBuild, emacs, fetchurl, lib }: elpaBuild {
+        pname = "myers";
+        version = "0.1";
+        src = fetchurl {
+          url = "https://elpa.gnu.org/packages/myers-0.1.el";
+          sha256 = "0yrxklkksj16cfbvwmdxjj43vngjd6q0fivib1xim3c9g3c9b670";
+        };
+        packageRequires = [ emacs ];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/myers.html";
+          license = lib.licenses.free;
+        };
+      }) {};
     nameless = callPackage ({ elpaBuild, emacs, fetchurl, lib }: elpaBuild {
         pname = "nameless";
         version = "1.0.1";
@@ -1217,10 +1269,10 @@
       }) {};
     oauth2 = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "oauth2";
-        version = "0.10";
+        version = "0.11";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/oauth2-0.10.el";
-          sha256 = "0rlxmbb88dp0yqw9d5mdx0nxv5l5618scmg5872scbnc735f2yna";
+          url = "https://elpa.gnu.org/packages/oauth2-0.11.el";
+          sha256 = "0ydkc9jazsnbbvfhd47mql52y7k06n3z7r0naqxkwb99j9blqsmp";
         };
         packageRequires = [];
         meta = {
@@ -1257,10 +1309,10 @@
       }) {};
     org = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "org";
-        version = "20160516";
+        version = "20160725";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/org-20160516.tar";
-          sha256 = "164v1zddgyfy9v1qhl1fqz2vcgm5w4dhfmra5ngpgnjh1402l0pm";
+          url = "https://elpa.gnu.org/packages/org-20160725.tar";
+          sha256 = "05ky7hlsjqlml14ss9hcj2756clvsi1f26gv7a01d923m3drkqjc";
         };
         packageRequires = [];
         meta = {
@@ -1337,10 +1389,10 @@
     python = callPackage ({ cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
     elpaBuild {
         pname = "python";
-        version = "0.25.1";
+        version = "0.25.2";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/python-0.25.1.el";
-          sha256 = "16r1sjq5fagrvlnrnbxmf6h2yxrcbhqlaa3ppqsa14vqrj09gisd";
+          url = "https://elpa.gnu.org/packages/python-0.25.2.el";
+          sha256 = "1ac2ipyg49sb0lz3n0ykj2s6592abd38l5d1cpbmv73j13l8zq5i";
         };
         packageRequires = [ cl-lib emacs ];
         meta = {
@@ -1427,14 +1479,15 @@
           license = lib.licenses.free;
         };
       }) {};
-    rudel = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
+    rudel = callPackage ({ cl-generic, cl-lib ? null, elpaBuild, emacs, fetchurl, lib }:
+    elpaBuild {
         pname = "rudel";
         version = "0.3";
         src = fetchurl {
           url = "https://elpa.gnu.org/packages/rudel-0.3.tar";
           sha256 = "041yac9a7hbz1fpmjlmc31ggcgg90fmw08z6bkzly2141yky8yh1";
         };
-        packageRequires = [];
+        packageRequires = [ cl-generic cl-lib emacs ];
         meta = {
           homepage = "https://elpa.gnu.org/packages/rudel.html";
           license = lib.licenses.free;
@@ -1468,10 +1521,10 @@
       }) {};
     seq = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "seq";
-        version = "2.15";
+        version = "2.16";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/seq-2.15.tar";
-          sha256 = "09wi1765bmn7i8fg6ajjfaxgs4ipc42d58zx2fdqpidrdg9c7q73";
+          url = "https://elpa.gnu.org/packages/seq-2.16.tar";
+          sha256 = "1fc1cjbb3lrxgkhzvg4bkpxr408hhg8kqa07n0jfalrdzaa3bika";
         };
         packageRequires = [];
         meta = {
@@ -1918,10 +1971,10 @@
     xelb = callPackage ({ cl-generic, elpaBuild, emacs, fetchurl, lib }:
     elpaBuild {
         pname = "xelb";
-        version = "0.7";
+        version = "0.9";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/xelb-0.7.tar";
-          sha256 = "0i4336a8xns6zp82dj77w5gjgv3mfngcjsw7ghyf7bb7flh8ipw1";
+          url = "https://elpa.gnu.org/packages/xelb-0.9.tar";
+          sha256 = "19gv08wxs2s337y1wv2i19a0vk8w6733l9mryn334yy2m5031vxh";
         };
         packageRequires = [ cl-generic emacs ];
         meta = {
@@ -1945,10 +1998,10 @@
     yasnippet = callPackage ({ cl-lib ? null, elpaBuild, fetchurl, lib }:
     elpaBuild {
         pname = "yasnippet";
-        version = "0.9.1";
+        version = "0.10.0";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/yasnippet-0.9.1.tar";
-          sha256 = "0b88q10dxa13afjzpkwgjlrzzvwiiqsi9jr73pxnsy4q1n1n2vml";
+          url = "https://elpa.gnu.org/packages/yasnippet-0.10.0.tar";
+          sha256 = "0vh70i73rknaxzglr4nragassgpjy2lj5mca2x6wqiqmv7mc8xdv";
         };
         packageRequires = [ cl-lib ];
         meta = {
