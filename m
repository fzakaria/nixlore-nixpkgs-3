From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] vimPlugins: auto-update
Date: Mon, 07 Nov 2016 15:44:04 +0000
Message-ID: <20237.patch.d8652a053b01@nixpkgs.nixlore.dev>
In-Reply-To: <20237@nixpkgs.nixlore.dev>
References: <20237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20237/commits/d8652a053b018b14239e45d72e3d5a7eb30d2964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rename couldn't be fetched; new URL should be OK.
- Two plugins got re-ordered (added ad-hoc, apparently).
- ctrlp* is suspected to contain non-generated code;
  I left it untouched this round but it should be fixed.
  /cc @carlsverre for 71a94dfd9
---
 pkgs/misc/vim-plugins/default.nix      | 402 +++++++++++++------------
 pkgs/misc/vim-plugins/vim-plugin-names |   2 +-
 2 files changed, 203 insertions(+), 201 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index a8abd86e1941..a230902916c2 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -133,11 +133,11 @@ rec {
   };
 
   Gist = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "Gist-2015-10-25";
+    name = "Gist-2016-10-10";
     src = fetchgit {
       url = "git://github.com/mattn/gist-vim";
-      rev = "88c331e2e07765090112a396e5e119b39b5aa754";
-      sha256 = "0z7qnkgv8ryyiwikz6v6vpqypr2gh2hih27cil02rs4ci4041w74";
+      rev = "f0d63579eab7548cf12f979dc52ef5a370ecbe63";
+      sha256 = "06nix49j4inxy3rkcv32f4ka89g4crqwfqnrm3b76iwwky8m2p17";
     };
     dependencies = [];
 
@@ -177,11 +177,11 @@ rec {
   };
 
   Syntastic = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "Syntastic-2016-10-04";
+    name = "Syntastic-2016-10-30";
     src = fetchgit {
       url = "git://github.com/scrooloose/syntastic";
-      rev = "75b1095586b1cb685ccb0e69004bcd4ae75b37da";
-      sha256 = "1hlw6ahlfm4k837zy079acv4lih2r2l9d8fwzb8d970r55p6qffb";
+      rev = "734fde7f0b84ff3f670ab5772ed1b8b0c8c16770";
+      sha256 = "18nw0zw8h537d189n0z244fllbyyb9fw47brnmsw82w90b771723";
     };
     dependencies = [];
 
@@ -199,44 +199,44 @@ rec {
   };
 
   Tagbar = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "Tagbar-2016-09-25";
+    name = "Tagbar-2016-11-07";
     src = fetchgit {
       url = "git://github.com/majutsushi/tagbar";
-      rev = "2955f71856536d503c79c15daab3de890a6d83e9";
-      sha256 = "16hz3mvfz4q4sxg2vq2m2gkmpwhchql14yxw1ws05qqnyy0jbxk2";
+      rev = "01f57ac5643b0365021ab891f78519d849867a5e";
+      sha256 = "0k0006r895m19kpwqy1ibiia5qm47v4h3mgrlr349wlzqibhmws1";
     };
     dependencies = [];
 
   };
 
   The_NERD_Commenter = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "The_NERD_Commenter-2016-08-31";
+    name = "The_NERD_Commenter-2016-10-10";
     src = fetchgit {
       url = "git://github.com/scrooloose/nerdcommenter";
-      rev = "fdc611c8f4dbb5bed57fe95d076cf82e9bcb5e7d";
-      sha256 = "0qdryph7mjny3vcb6255q75fykxps7wvyzibfb3lxrkvqv6i1dlr";
+      rev = "97cb982f1f0d0631b34b71b065e162916bee4036";
+      sha256 = "136nirs1zi0pjz06yyw2q72ypwmmj25fkl9fjaqgc5q472d77d0v";
     };
     dependencies = [];
 
   };
 
   The_NERD_tree = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "The_NERD_tree-2016-10-04";
+    name = "The_NERD_tree-2016-10-21";
     src = fetchgit {
       url = "git://github.com/scrooloose/nerdtree";
-      rev = "f26eaf83551631e683e339f00e2c97bd6e8356d7";
-      sha256 = "0vljxnnlm7sdhb61z4114lzjy6gi59y3ym5fynplvccsbv0s47r2";
+      rev = "eee431dbd44111c858c6d33ffd366cae1f17f8b3";
+      sha256 = "1fyz3fp2v77piydadcg47pbb7dds9b015kj1baqaxr4gn2gfwq7f";
     };
     dependencies = [];
 
   };
 
   UltiSnips = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "UltiSnips-2016-09-19";
+    name = "UltiSnips-2016-10-24";
     src = fetchgit {
       url = "git://github.com/SirVer/ultisnips";
-      rev = "97a280417b9ebcd098283b46ba9f144c6344bb8d";
-      sha256 = "030n4f5mwxlq6qfizh82s5h8zlfm3qdh0lc3rc01p0nwbgpvyrg3";
+      rev = "71c39721de9cb2d67478e8b8c1a543e006fb67df";
+      sha256 = "13lm1fb007ny70pxsvc5wf9s0n90lvimya1n2nn2pyxsnwm416fw";
     };
     dependencies = [];
 
@@ -342,11 +342,11 @@ rec {
   };
 
   fugitive = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "fugitive-2016-08-08";
+    name = "fugitive-2016-11-05";
     src = fetchgit {
       url = "git://github.com/tpope/vim-fugitive";
-      rev = "aac85a268e89a6c8be79341e130ac90256fadbd6";
-      sha256 = "1hsq8lgw1gn99y0rr214bcc9vlw0kx8yajci7dimwhbh817kq5v4";
+      rev = "b3a8be6975dcc27b523b030bf5d35d9c737aef18";
+      sha256 = "1qizj0xmpaj32b9f8p2d76s5rsvm8cxv0rh5yiczlgfvflbi587r";
     };
     dependencies = [];
 
@@ -375,44 +375,44 @@ rec {
   };
 
   vim-autoformat = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-autoformat-2016-09-09";
+    name = "vim-autoformat-2016-11-02";
     src = fetchgit {
       url = "git://github.com/Chiel92/vim-autoformat";
-      rev = "f6fabad46f34afd75ae74995c10813eab7021bbf";
-      sha256 = "1n9ij49npiksdhzdkv2wn6cx2kyn62f3j2ins0ng85kzgh83a0jc";
+      rev = "15ee797ad37093e9841b41c121c8d93cf1dedf93";
+      sha256 = "10alg9a8mhasqp26mg7xlran1x474ip3k03s2sjhlvizy6mv5rba";
     };
     dependencies = [];
 
   };
 
   vim-nix = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-nix-2016-08-07";
+    name = "vim-nix-2016-11-02";
     src = fetchgit {
       url = "git://github.com/LnL7/vim-nix";
-      rev = "a61495a762feacc00f24cab4392b09cc3250decf";
-      sha256 = "0icq9nawm6s4qzb9q62y3fdq4ixbfwmmgk141fnfqzq6ya1azxac";
+      rev = "b06cccd8ff61149b13d3fc8b7e0d06caa55c9888";
+      sha256 = "0d1wxxijyyl449f81asl9d31kg0wvs3m0fypin172ahgpf3lyar4";
     };
     dependencies = [];
 
   };
 
   deoplete-nvim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "deoplete-nvim-2016-10-01";
+    name = "deoplete-nvim-2016-11-04";
     src = fetchgit {
       url = "git://github.com/Shougo/deoplete.nvim";
-      rev = "0e663c022a8f9b318ad494de4246754ad34effb3";
-      sha256 = "1w3riv8x8x4hgdyhabcis25f1scapgw9r4xzlnfrz809l25wwxds";
+      rev = "5fc5ed772de138439322d728b103a7cb225cbf82";
+      sha256 = "1nn9k9rk6m3x48mm6mlji374vkrgwz1rf3pp8smd1hj30dy0njfk";
     };
     dependencies = [];
 
   };
 
   Spacegray-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "Spacegray-vim-2016-06-04";
+    name = "Spacegray-vim-2016-10-30";
     src = fetchgit {
       url = "git://github.com/ajh17/Spacegray.vim";
-      rev = "adb621e3d1df5f55d60383717bbae4533fda9c62";
-      sha256 = "15n92rllri11ckdy1dykllx7xpgscvhfqa55z5sl66zicnrv89c9";
+      rev = "79936a4434bf57b64c2d73320e62b4e67d84af74";
+      sha256 = "0dg037aw99yjdirw6f8v6da1lyf5ba2c6bni2wnka6bmzqx0k53r";
     };
     dependencies = [];
 
@@ -430,22 +430,22 @@ rec {
   };
 
   vim-css-color = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-css-color-2016-09-06";
+    name = "vim-css-color-2016-10-11";
     src = fetchgit {
       url = "git://github.com/ap/vim-css-color";
-      rev = "499a3767d5d5af8cd427007d2a38623d339f2f85";
-      sha256 = "026n85pi85jx5ph1v2ss2fhzm2x02v9kx7w97367p3vmd2cggba3";
+      rev = "27903efc1b5330230d5c8c336c26ac7a8ac2e5dc";
+      sha256 = "0kr9xf2y001d42x7fam50qbd09fb3rr374qv8m2p5z2d9c21par1";
     };
     dependencies = [];
 
   };
 
   neomake = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neomake-2016-10-03";
+    name = "neomake-2016-11-04";
     src = fetchgit {
       url = "git://github.com/benekastah/neomake";
-      rev = "4771be7bee6023568f80dc21fdda071693b81cca";
-      sha256 = "1bkn98iwfx6fhccnwxjh694w2yjfvczkrbm7h6mjkl8n8zka93kc";
+      rev = "0c8795de4519600c204227fdf86c83ca499db783";
+      sha256 = "0vif3jxrxpq8imnhbkl82fb7vvfi4illxxm6drl6wd5wijfwq39k";
     };
     dependencies = [];
 
@@ -474,44 +474,44 @@ rec {
   };
 
   spacevim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "spacevim-2016-09-15";
+    name = "spacevim-2016-10-25";
     src = fetchgit {
       url = "git://github.com/ctjhoa/spacevim";
-      rev = "b90e12ebc43fdc4cf6b75004d319c25b29efdf8f";
-      sha256 = "1hz84amsl9374mdsgg6szrsnf15kmqa3n2hmcagy5xmbj7fz1msc";
+      rev = "51d936482ce0710f6211aefca45cd33ab59d8444";
+      sha256 = "156sc8ynj1mg75i7n3dpm5nqlwcw727m41jw32fm3pahr3yq3ydq";
     };
     dependencies = [];
 
   };
 
   ctrlp-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "ctrlp-vim-2016-10-02";
+    name = "ctrlp-vim-2016-11-07";
     src = fetchgit {
       url = "git://github.com/ctrlpvim/ctrlp.vim";
-      rev = "c6d1fc5e58d689bfb104ff336aeb89d9ef1b48e2";
-      sha256 = "0m23yrmgbwaj35yh38sj43r16q090l4vbgijpyv1danmf7ws6q1f";
+      rev = "88b61e77a285d10d0163bd383d3bb2909ea2ddca";
+      sha256 = "0zb5hcsbgvbsp5h0alkqyqbikzicl29mraw787p2chbps10n1qjw";
     };
     dependencies = [];
 
   };
 
   agda-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "agda-vim-2016-09-06";
+    name = "agda-vim-2016-10-22";
     src = fetchgit {
       url = "git://github.com/derekelkins/agda-vim";
-      rev = "03e8cc9a8c7a58c431a32f50e80fe0fefe0c3f41";
-      sha256 = "0qkfxyddp3j14hz1vmm499dnkrgqzr2xsaxi6dz61alq65r4xbl9";
+      rev = "5c698a0dcc4881ea8fbe672e60aaca70d4c8b6f4";
+      sha256 = "0ii9gmwnc97zjis7d0a230gbh4pqvx4ja83aypmpmy67s3sxhwvf";
     };
     dependencies = [];
 
   };
 
   vim-jade = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-jade-2016-06-28";
+    name = "vim-jade-2016-10-31";
     src = fetchgit {
       url = "git://github.com/digitaltoad/vim-jade";
-      rev = "f3950a72ea92f2c372846e763dad1f1151a38fb1";
-      sha256 = "1wa7zf24szmwchk608s5ikv14jzch9nl8isrn9ji9sz2511w50wp";
+      rev = "cc1bddc890f4856aa0511fdfd7c55d2e66f688b5";
+      sha256 = "1d5rbaslvr14lcdffrxp0ycsm2nzvq5zyjk0x0nzwhzvvs4fqi40";
     };
     dependencies = [];
 
@@ -528,6 +528,17 @@ rec {
 
   };
 
+  editorconfig-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "editorconfig-vim-2016-07-16";
+    src = fetchgit {
+      url = "git://github.com/editorconfig/editorconfig-vim";
+      rev = "a459b8cfef00100da40fd69c8ae92c4d1e63e1d2";
+      sha256 = "03slzk7jgr348f59pxghmd9giwla63lxmwvripg99zrlgl0pvp5g";
+    };
+    dependencies = [];
+
+  };
+
   acp = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "acp-2013-02-05";
     src = fetchgit {
@@ -551,11 +562,11 @@ rec {
   };
 
   vim-localvimrc = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-localvimrc-2016-08-18";
+    name = "vim-localvimrc-2016-10-07";
     src = fetchgit {
       url = "git://github.com/embear/vim-localvimrc";
-      rev = "2d4c622da0bd04669cd149c6f424d0771708e8d6";
-      sha256 = "0j5344riafqr330q9jiglcqaffmcppq6r1512866cmkk000r6lc0";
+      rev = "f0c9b8d0b6f0d4c83d9dba5137772bd6c97afb4e";
+      sha256 = "02dzh8gckbpdifh7nmfzwn6qs3swjm783ld4h7dl1ky6xq4f06mv";
     };
     dependencies = [];
 
@@ -584,11 +595,11 @@ rec {
   };
 
   vim-go = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-go-2016-10-04";
+    name = "vim-go-2016-10-23";
     src = fetchgit {
       url = "git://github.com/fatih/vim-go";
-      rev = "1f8e10cebdacfd7a6809741a9eb04b5e1c3bc6ec";
-      sha256 = "1iyqa0pklba5badxmak8b8wp0xryk9fi8qky1fj9m8lchv7s69nn";
+      rev = "10c805b83f160eb9e7f9cbe00d26c1b6d06ba636";
+      sha256 = "0316kzmwb2p91rwz31ddr7r5bd52aa7jxzkb3vdhdb7f3bmcwx3q";
     };
     dependencies = [];
 
@@ -606,44 +617,44 @@ rec {
   };
 
   floobits-neovim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "floobits-neovim-2016-06-20";
+    name = "floobits-neovim-2016-10-07";
     src = fetchgit {
       url = "git://github.com/floobits/floobits-neovim";
-      rev = "cd9247f2ddeab1f9da247d495127b1a836415783";
-      sha256 = "12r0xmb5fl6gj47dr8xwiw0pan4xdwjxjjnyi5smfy4sg29lzwl7";
+      rev = "85d3493d05ac1d7f5606d40fbe619df16af917bc";
+      sha256 = "16c12dgk60mmhyijfk4f33k8i48r1hpjlnxlvdk5kymv7b2xq0fa";
     };
     dependencies = [];
 
   };
 
   psc-ide-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "psc-ide-vim-2016-09-07";
+    name = "psc-ide-vim-2016-11-05";
     src = fetchgit {
       url = "git://github.com/frigoeu/psc-ide-vim";
-      rev = "3c376289d368b7175cb6c10e2960f08830ee4cb4";
-      sha256 = "0mzczy73asw66qz3zqbf48i95qfjrv1rhky9zyl5qcwlay1gyfvj";
+      rev = "bb7f0ef6620899cb6256e3ee5956d3b30769488b";
+      sha256 = "1x47phq0shap338as120vf0srl69fas11kggzsxjg1dxblg69iww";
     };
     dependencies = [];
 
   };
 
   vim-jsonnet = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-jsonnet-2016-10-01";
+    name = "vim-jsonnet-2016-10-11";
     src = fetchgit {
       url = "git://github.com/google/vim-jsonnet";
-      rev = "fb99d65bb42438fa65fb46051243bbae20a75e31";
-      sha256 = "19c2jwpabsx16m23mzfspazlj565ra3xzsibm9283k46dlax9mwh";
+      rev = "bf1997a5607912cc121fe617a6fef76d3d872aa4";
+      sha256 = "04vgbzknz7x6r8gwvlajjqd653fvv1x4szib00bnzw87vsagdiiy";
     };
     dependencies = [];
 
   };
 
   vim-leader-guide = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-leader-guide-2016-10-03";
+    name = "vim-leader-guide-2016-11-06";
     src = fetchgit {
       url = "git://github.com/hecal3/vim-leader-guide";
-      rev = "0d08f2f5603d61b0099d2323e0ca4ab30f8a4d49";
-      sha256 = "0035yzgswqfamcvrbxcjbxs5lywcg5vsrddlnawx8x0rzm4az5nh";
+      rev = "b1dd2667cb74147c06853c39530984fbc629eb48";
+      sha256 = "0xacamv3dcnkdh9xclvw76fp20rxgqb1m3068l582c6g5p7lj0yi";
     };
     dependencies = [];
 
@@ -661,22 +672,22 @@ rec {
   };
 
   calendar-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "calendar-vim-2016-09-20";
+    name = "calendar-vim-2016-11-06";
     src = fetchgit {
       url = "git://github.com/itchyny/calendar.vim";
-      rev = "38b2cf96acf2cb1dc033de4b499f5b223adebacd";
-      sha256 = "1yi16vj3if5l55f7pava75fd412skj7nmj4r73dpkqa36dg0xljw";
+      rev = "ca4b4b2ed364831ba27d50f17b44d1e9506715ef";
+      sha256 = "1i2ywg0h3rb6f05k7ahng9bvjg7hxqdg1nzcijs5m6kxkn8kjj2k";
     };
     dependencies = [];
 
   };
 
   lightline-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "lightline-vim-2016-10-05";
+    name = "lightline-vim-2016-11-06";
     src = fetchgit {
       url = "git://github.com/itchyny/lightline.vim";
-      rev = "9e8d9f68dfe9b19eba343f796ffd16933a4dc77d";
-      sha256 = "02sc5sv0clm79b0p0ayk20j750c6gmw0akg6k9lz9dp9aryx8r9i";
+      rev = "836d4c84f76e7066bcfa4c6c60449714cf2b2c45";
+      sha256 = "0qdhpwr4iyifmk0l463s4k5nm8k744ycvxmxgz3s38vkn8q5y06w";
     };
     dependencies = [];
 
@@ -716,22 +727,22 @@ rec {
   };
 
   vim-orgmode = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-orgmode-2016-07-12";
+    name = "vim-orgmode-2016-11-03";
     src = fetchgit {
       url = "git://github.com/jceb/vim-orgmode";
-      rev = "e76c0f07e9193e08df2b8eeb95ef6240b494797f";
-      sha256 = "00ys1qf8hbigrdxshs5xvg662xcd6qaiw2g1nr21pfs682qdjsyf";
+      rev = "304fd3ced3b929a8507e460b99b0bf4e6a9b3c7d";
+      sha256 = "13r4mnqng5hsiarqdrr3vqa4frf6jlwlaxpl72czvpyrvd4mvc2m";
     };
     dependencies = [];
 
   };
 
   vim-buffergator = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-buffergator-2016-04-07";
+    name = "vim-buffergator-2016-10-19";
     src = fetchgit {
       url = "git://github.com/jeetsukumaran/vim-buffergator";
-      rev = "611966d1ced784d5659c5dc07e984fabd95d917f";
-      sha256 = "1brb6qwlgxq4zcmrqp7wf2zvfvdq4zm8ynzg8wg9rq5cmyp8f61z";
+      rev = "c07d16dd3df10bbb5adc3e9b009e341bfa1f673e";
+      sha256 = "0bj70lkqizfzmaxwrxcqv1151kx37v2v57aaqy4vcnfn04wq3h95";
     };
     dependencies = [];
 
@@ -748,6 +759,17 @@ rec {
 
   };
 
+  auto-pairs = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "auto-pairs-2016-07-17";
+    src = fetchgit {
+      url = "git://github.com/jiangmiao/auto-pairs";
+      rev = "1b3a1efb078fdf74d4013308b63de57dfda0cc8e";
+      sha256 = "1g5gb9xvc9xw3rxg8p4w3qcsdl3xfpi5ax380916aq237kmrnzdk";
+    };
+    dependencies = [];
+
+  };
+
   vim-nerdtree-tabs = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "vim-nerdtree-tabs-2016-09-19";
     src = fetchgit {
@@ -793,11 +815,11 @@ rec {
   };
 
   fzf-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "fzf-vim-2016-09-30";
+    name = "fzf-vim-2016-10-29";
     src = fetchgit {
       url = "git://github.com/junegunn/fzf.vim";
-      rev = "7d1b007cb234d181fd09a50e40e50cb49642861b";
-      sha256 = "1011n55n6anfd5cc4cafr1clkdbb2yd9lyzpk7yb4jzmvjvsx64b";
+      rev = "0bc9b231fbab6749f18f2f34cc21c649b9a7d3ed";
+      sha256 = "1gpy744qd7hch1ab7kfzz1njg74hasvh53w7kbm7ni5sw7pn5w64";
     };
     dependencies = [];
 
@@ -859,33 +881,33 @@ rec {
   };
 
   vimtex = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vimtex-2016-10-03";
+    name = "vimtex-2016-11-04";
     src = fetchgit {
       url = "git://github.com/lervag/vimtex";
-      rev = "abf50a3f04dff85e2e1fb7f8f5123e54dce32706";
-      sha256 = "0vln1y2w13fjsvqd5pqjkqx62q3gbhmgkx49i5rdx9vblmg77n7y";
+      rev = "fa1adca64aea62d512bbc9e0b0f4b88ac8667ed4";
+      sha256 = "0gnz4jh5gagnk06jndmxqmjhymbnpjz18wx5i071q7imkv0420s4";
     };
     dependencies = [];
 
   };
 
   vim-easymotion = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-easymotion-2016-05-07";
+    name = "vim-easymotion-2016-10-19";
     src = fetchgit {
       url = "git://github.com/lokaltog/vim-easymotion";
-      rev = "5c6f3cd9a713491e6b32752a05c45198aa91540a";
-      sha256 = "0nr50c6hsg43bc86gkiram5whkggjpszffl8xkqxdmlspz9h96v3";
+      rev = "11632455de8caa40f264501df8f0a3e249cf0595";
+      sha256 = "1lmmahpsghfqnri7wi2i9370q4dfzpdbafabi97vfxyyclxj4bz9";
     };
     dependencies = [];
 
   };
 
   rainbow = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "rainbow-2016-08-08";
+    name = "rainbow-2016-10-28";
     src = fetchgit {
       url = "git://github.com/luochen1990/rainbow";
-      rev = "eeb35ccece20f2648b44580c484c6e57eec3c92b";
-      sha256 = "0s1ygjm5czzj1idrw4f13gg60zljznb6bs7fps4i3wl2mbmw5641";
+      rev = "906094f73a46ab4636806541b50c5d4182fa09e1";
+      sha256 = "1za2pwv24yiap2655wagyg4yd69g1xqwayazablwj7x1wvqdvd5p";
     };
     dependencies = [];
 
@@ -907,22 +929,22 @@ rec {
   };
 
   vim-startify = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-startify-2016-07-21";
+    name = "vim-startify-2016-10-31";
     src = fetchgit {
       url = "git://github.com/mhinz/vim-startify";
-      rev = "3f7b8d7b5e8b9f7670f7bcfab3596cb72930ca5e";
-      sha256 = "00shnn7wmi3y3354ppd4dgjkxzdnj6cc9wa5sp998y7jlxnc84i9";
+      rev = "9732427469c6933cbedeb7e662c70a2aaf4e63d2";
+      sha256 = "022ibyqq140130x8c2901sskh03q516ghnc25i41qv6b2hcsq1ad";
     };
     dependencies = [];
 
   };
 
   lushtags = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "lushtags-2016-04-26";
+    name = "lushtags-2016-10-12";
     src = fetchgit {
       url = "git://github.com/mkasa/lushtags";
-      rev = "641e4163d078e7c3844f2ac82a8153a3ef06484b";
-      sha256 = "1zqgvflkw0pnrv6bzvlsd98sc2m7nk5w3bzqdzj3xdi8ahqx239g";
+      rev = "ef6410cd66c6729e6f4795222bdc0e406251f27a";
+      sha256 = "094cl57zfqjq7gpv4151zxipb6kd1czwx4nv6x8wsl3n0z4p3jkx";
     };
     dependencies = [];
 
@@ -962,11 +984,11 @@ rec {
   };
 
   haskell-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "haskell-vim-2016-09-08";
+    name = "haskell-vim-2016-11-05";
     src = fetchgit {
       url = "git://github.com/neovimhaskell/haskell-vim";
-      rev = "962d39f9ef24b9f7af65f10058fd4fff31eb26b4";
-      sha256 = "159lr2cl27chpcicdisaz8fk0iy8lz5c0p9mi2lw1advinjxz3zb";
+      rev = "cf2f339d2b551547d4f5a365db17f0f12b99a0c0";
+      sha256 = "1zdq7rc7bklz88df2cwgw7n43z0mn4fylx7gyfmi8sfm1bx5avnj";
     };
     dependencies = [];
 
@@ -995,11 +1017,11 @@ rec {
   };
 
   vim-racer = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-racer-2016-10-01";
+    name = "vim-racer-2016-10-18";
     src = fetchgit {
       url = "git://github.com/racer-rust/vim-racer";
-      rev = "78774aee6be126f5dcf576042ac4872e04a1a3a7";
-      sha256 = "10rv21g72pkaakxqr016l9r42hjiys1rhhhbnv3pmmfqv38ifx0a";
+      rev = "6c87080bdb145595e37c304fd8b570b349eda381";
+      sha256 = "1hjf8j7jnf2vb62w6zv3xm0hdhjmm0hxqq18symxfqpkii1kwx6c";
     };
     dependencies = [];
 
@@ -1017,33 +1039,33 @@ rec {
   };
 
   vim-grammarous = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-grammarous-2016-09-28";
+    name = "vim-grammarous-2016-10-07";
     src = fetchgit {
       url = "git://github.com/rhysd/vim-grammarous";
-      rev = "580785b4313613c1fd47ac291d92e1458f3ac2e3";
-      sha256 = "0fxnzyb0svmgb3jc9dh6kfxli59kx3289hgwzcclfcff0m9df7q0";
+      rev = "81ff81d1ac5e2ea059600588165ba9b2ecb854eb";
+      sha256 = "1xpm1j64f5c62d7dnpkc9lfg6qh0nwjbnk3a5gqmz3iy4z1hsdwb";
     };
     dependencies = [];
 
   };
 
   rust-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "rust-vim-2016-09-30";
+    name = "rust-vim-2016-10-28";
     src = fetchgit {
       url = "git://github.com/rust-lang/rust.vim";
-      rev = "2030019e1a5d0593dc662a0c37f3d06c4de8c252";
-      sha256 = "1d53aw4lprvf7qmk87jar8w7dkqara8k3hdm3qjhjlc1a7qv6i9v";
+      rev = "59e5e2f8b7df21eb438124b95c7295da9c53e1d7";
+      sha256 = "1zdx29l6lhini9562j75g3d41yvjf78pi8cady16i7644hw11r0m";
     };
     dependencies = [];
 
   };
 
   neoformat = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neoformat-2016-09-23";
+    name = "neoformat-2016-11-05";
     src = fetchgit {
       url = "git://github.com/sbdchd/neoformat";
-      rev = "c15243abdbfef8d0c6d626d6f3676f3694e13131";
-      sha256 = "18qsw1z98mg0x3rdvd0j95vyl0n4kacxz4viv600aiisv20s30i3";
+      rev = "8a4d9783879e404bd0a9e185dfec2cd6cd529c31";
+      sha256 = "076cm2cg4kyps7n5d3kp2vjcwvkay20f1pl26yvdsjac14w6x9l9";
     };
     dependencies = [];
 
@@ -1061,44 +1083,44 @@ rec {
   };
 
   neocomplete-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neocomplete-vim-2016-09-30";
+    name = "neocomplete-vim-2016-10-19";
     src = fetchgit {
       url = "git://github.com/shougo/neocomplete.vim";
-      rev = "16d650348538f780d282863ecbdcc45319d36522";
-      sha256 = "0var0md485r6kfrsdbd9zmmid6z7zvqhl5n71q8fjnvsgsb9v6a6";
+      rev = "4bf7526a1c8cca9f8614e8a09178f334eaca0481";
+      sha256 = "1qpxqvdiglisl8bnh1wli957lwr56mq96pm266qmwj6d38h8yby7";
     };
     dependencies = [];
 
   };
 
   neosnippet-snippets = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neosnippet-snippets-2016-09-26";
+    name = "neosnippet-snippets-2016-11-05";
     src = fetchgit {
       url = "git://github.com/shougo/neosnippet-snippets";
-      rev = "be02928b14cae1effbe4388da4d5a75215344ba6";
-      sha256 = "1r3v229plm8qizy0m83rrl0y4b5m2lawc3c22q4zpm9l28hxk084";
+      rev = "4431bf176650696d5a8dd93814812afd0d06212c";
+      sha256 = "0fbwzlvdbrmia97pyzgyffbqrimp2dxjn6cc45ia1kqgnhwdk4pd";
     };
     dependencies = [];
 
   };
 
   neosnippet-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neosnippet-vim-2016-09-11";
+    name = "neosnippet-vim-2016-11-04";
     src = fetchgit {
       url = "git://github.com/shougo/neosnippet.vim";
-      rev = "a1508f88729e1c5912dd12417553f178494c4dd2";
-      sha256 = "14pjz6grz56ab65al2h9vn9nlqr6r9cqa8qghdg3rj0sy40lyz7a";
+      rev = "22bf9611263fcc9fd2c4bd61031053624ff82714";
+      sha256 = "0f0j0spw8zkvrfhbdlk020y19fh4awhhqwc3ylnxday3q5avxa16";
     };
     dependencies = [];
 
   };
 
   unite-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "unite-vim-2016-09-30";
+    name = "unite-vim-2016-11-04";
     src = fetchgit {
       url = "git://github.com/shougo/unite.vim";
-      rev = "504edce8c33207c522d6fe8f7864e0c25f25757f";
-      sha256 = "0nn3h8nj258s55qwgsskcw028lnsl66x32mq0k6yyklwljplfn1s";
+      rev = "f3f6df24c04faf29ae4d716aa776f85e88e7ea38";
+      sha256 = "1yyw1blg82g6d8dbl6f4kgfka3d5lh0vgjmp310aysqdhnfag2az";
     };
     dependencies = [];
 
@@ -1124,11 +1146,11 @@ rec {
   };
 
   vimshell-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vimshell-vim-2016-09-05";
+    name = "vimshell-vim-2016-10-20";
     src = fetchgit {
       url = "git://github.com/shougo/vimshell.vim";
-      rev = "371f0774907713959fedbdb37973a55e60428f42";
-      sha256 = "0jgfqsk2g6hlmks7c5ig0wlpzmdv6dlf91kdiiqfnli9xsfaq0i8";
+      rev = "b42ba02a491d6a4b6daa3178a747e59e7b1800c7";
+      sha256 = "1vpxyfyc9p8h5pwmkdqfvvyxgddbzbmycnzpn9kbyxz89r8k94kj";
     };
     dependencies = [ "vimproc-vim" ];
   };
@@ -1178,11 +1200,11 @@ rec {
   };
 
   vim-quickrun = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-quickrun-2016-09-22";
+    name = "vim-quickrun-2016-10-16";
     src = fetchgit {
       url = "git://github.com/thinca/vim-quickrun";
-      rev = "25b23f3519aabf2515fa4c70390bbea507516377";
-      sha256 = "1rb1i8bv2g95l5pp5rmaf4xidqjbkk05dz8kb6b9fdzjnskr0mca";
+      rev = "c4c368c835b91c012b011dde613a914c0e167fd0";
+      sha256 = "0hk7y7gkcxkzgp102x2b3igx7pq194h6ixahmv8s9qv5ndv2km4s";
     };
     dependencies = [];
 
@@ -1244,11 +1266,11 @@ rec {
   };
 
   youcompleteme = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "youcompleteme-2016-10-04";
+    name = "youcompleteme-2016-11-04";
     src = fetchgit {
       url = "git://github.com/valloric/youcompleteme";
-      rev = "c1cd62dc3c522d49b1989aceb64566326db2fcf2";
-      sha256 = "01bqgg7zlfhyri0cwx24mf2rbvr063c7sm5fz1kkccpqr77xiz7h";
+      rev = "4f2494e87ebd5a6e9b5dc10a436d4d943f137fe6";
+      sha256 = "03fl5ccql6v6da27wns0fiqcyhn0rmwx5vz7l3xqq1xg3x44m5n2";
     };
     dependencies = [];
     buildInputs = [
@@ -1287,22 +1309,22 @@ rec {
   };
 
   vim-airline-themes = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-airline-themes-2016-10-03";
+    name = "vim-airline-themes-2016-10-26";
     src = fetchgit {
       url = "git://github.com/vim-airline/vim-airline-themes";
-      rev = "3e8ecba0dea8b4ea35e81780a9aa00f2ca6823e8";
-      sha256 = "0dcf5pbysbfwrjf0ypnavw25h4k78y990l2j1ks1zbv6mpgg0kkw";
+      rev = "e03e9f62d25f9afb04c88ec6ca66cf2098242016";
+      sha256 = "0c6qnh7xjp7qiw5hdz4a3n9v4fk7vynm592aqs4cmhhgjfv1s845";
     };
     dependencies = [];
 
   };
 
   vim-pandoc = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-pandoc-2016-09-13";
+    name = "vim-pandoc-2016-11-05";
     src = fetchgit {
       url = "git://github.com/vim-pandoc/vim-pandoc";
-      rev = "035d0154fc9d5c974f810ee88a4b223c7e8bec31";
-      sha256 = "00hrwdm5p5bjgwi29xv3hs84sxajwzy9iql6yg02qw3pgzyfa7gv";
+      rev = "a92155e8d3a5d8d4e4636783bdebb72ab465b89a";
+      sha256 = "0f4mf40h9h55nishgml833mj1n99wpxbahzgmmx3avfvhxcr97hm";
     };
     dependencies = [];
 
@@ -1320,11 +1342,11 @@ rec {
   };
 
   vim-pandoc-syntax = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-pandoc-syntax-2016-07-27";
+    name = "vim-pandoc-syntax-2016-11-05";
     src = fetchgit {
       url = "git://github.com/vim-pandoc/vim-pandoc-syntax";
-      rev = "34339e2a5fe936549fa758546c40d7a906537a4b";
-      sha256 = "0mwhl2dn3hzj8275kaf01yjn401qb7nhi12lkdj7bdzmq856i1y1";
+      rev = "c76442ccbdd7889184683dc1d39c16c612c2c19f";
+      sha256 = "1ad60ls4xrbf01sjprksrx2j9x2y4m6gd7hq3p9ygrcmcxw64khm";
     };
     dependencies = [];
 
@@ -1419,22 +1441,22 @@ rec {
   };
 
   vim-wakatime = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-wakatime-2016-09-17";
+    name = "vim-wakatime-2016-11-01";
     src = fetchgit {
       url = "git://github.com/wakatime/vim-wakatime";
-      rev = "927ba8d2299a65ddab3e79644c48d06386dac2d5";
-      sha256 = "1qlzp5gdchvzvnjshh2sz2933wwhky8jdvg3j0rv6yyr95n14zff";
+      rev = "5fb34105de863ca90f3f8568b85fa017a42568af";
+      sha256 = "1flsdmf60fp8z0k080qfzdcpcb761zrj5qa3np2y9w24wbff9m5p";
     };
     dependencies = [];
     buildInputs = [ python ];
   };
 
   command-t = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "command-t-2016-06-14";
+    name = "command-t-2016-10-27";
     src = fetchgit {
       url = "git://github.com/wincent/command-t";
-      rev = "354c429dad34f7d163663943c948f819588b53d3";
-      sha256 = "1vkvc6ckza5b4ck52hv4rjclqi7x4f06dxkbqcqnia490m685v9q";
+      rev = "d2467c84af8a1f1a2d0366127550d0a241dd2548";
+      sha256 = "1r81a0wlj9aqx0s11h6ddkdwbahxbg1l425jdyrwvxwd973nwkj6";
     };
     dependencies = [];
     buildInputs = [ perl ruby ];
@@ -1458,11 +1480,11 @@ rec {
   };
 
   deoplete-jedi = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "deoplete-jedi-2016-10-04";
+    name = "deoplete-jedi-2016-10-22";
     src = fetchgit {
       url = "git://github.com/zchee/deoplete-jedi";
-      rev = "9df866cdf35eee085a3531c838659246ede686e9";
-      sha256 = "1qi91q0znz5qfq4f0rs07nkf5mf4x55gwb8fkk0hlfnly0qgba80";
+      rev = "57e5b61578d4d0a27fa75fd5f8dc21d110d60989";
+      sha256 = "050ck7k37lbvw44z7hdk530cswcqywrdfvw5v1bs37mjnh3l9dnj";
     };
     dependencies = [];
 
@@ -1502,11 +1524,11 @@ rec {
   };
 
   pathogen = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "pathogen-2016-01-26";
+    name = "pathogen-2016-10-13";
     src = fetchgit {
       url = "git://github.com/tpope/vim-pathogen";
-      rev = "8c91196cfd9c8fe619f35fac6f2ac81be10677f8";
-      sha256 = "17d1903spczg2rk0qzg94vvq41dwhmnxwajqgzcx4lmf606cfspi";
+      rev = "7ba2e1b67a8f8bcbafedaf6763580390dfd93436";
+      sha256 = "1g15wzyw9b93n3icwpscx4b4qkn23snbmqjqp867ba0w0z3h6hpv";
     };
     dependencies = [];
 
@@ -1546,11 +1568,11 @@ rec {
   };
 
   sleuth = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "sleuth-2015-06-07";
+    name = "sleuth-2016-11-06";
     src = fetchgit {
       url = "git://github.com/tpope/vim-sleuth";
-      rev = "a17462708aa40a7fc0afd4effa559087d8a2c908";
-      sha256 = "12s7nl3c15i9wyinhzw9biymsyw74akx96nzix9p9979nxhmi09m";
+      rev = "62c4f261874dd44e6cdc6788b4a6bc59f9dfe746";
+      sha256 = "13w4gv2k91ahdc25vhi0ilqphlnix1q5gddcihi8k7fapx990a9k";
     };
     dependencies = [];
 
@@ -1853,11 +1875,11 @@ rec {
   };
 
   vim-airline = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-airline-2016-09-28";
+    name = "vim-airline-2016-11-04";
     src = fetchgit {
       url = "git://github.com/vim-airline/vim-airline";
-      rev = "2be9a044e09f68bef0eb4dff27af7d22405968fe";
-      sha256 = "0n9p2pdh9cw6lfhf43nh71g8r73smnq65c0kadr88ywa54y92bxg";
+      rev = "258430db82329c1298750af91391c1b21a5a5b58";
+      sha256 = "16m884mfrhmnn12nclmdngkcknkhy1kcn4dhpkk7fs5i89yik1rj";
     };
     dependencies = [];
 
@@ -1897,11 +1919,11 @@ rec {
   };
 
   vim-gitgutter = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-gitgutter-2016-09-30";
+    name = "vim-gitgutter-2016-10-27";
     src = fetchgit {
       url = "git://github.com/airblade/vim-gitgutter";
-      rev = "4f9c5b0f3e2a20081edc1ec60a79640f7d55e3e0";
-      sha256 = "1bd7vvljgrbs6phwa8axpzzfhf4kcczmp0i1wwv3rn35sklnqc47";
+      rev = "1742a8f568df549f4daeda90174b54d0c371501f";
+      sha256 = "1d4d4lpf43dd5fpn3cqb3lrfr4k6ilmanmk9cymwf9byri3s4xdv";
     };
     dependencies = [];
 
@@ -1952,44 +1974,44 @@ rec {
   };
 
   vim-signature = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-signature-2016-07-25";
+    name = "vim-signature-2016-10-17";
     src = fetchgit {
       url = "git://github.com/kshenoy/vim-signature";
-      rev = "537651a3a6dac10442f3e5ea2bb55a0bfd3324a6";
-      sha256 = "0s0m75h8jqk0jykhhnjpw02ynvxw5pnsyjv0zb7n0azv96dvvznk";
+      rev = "f1f7108aacac5dc3a7e3b697c489f8271fa054b8";
+      sha256 = "0y9ls3m9l2f5jwkbfn26xhw1brp03c9ylmzxfnw28z2bfh5778iy";
     };
     dependencies = [];
 
   };
 
   vim-signify = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-signify-2016-09-28";
+    name = "vim-signify-2016-10-07";
     src = fetchgit {
       url = "git://github.com/mhinz/vim-signify";
-      rev = "faf7a0307180ec10418fa0eae85e68b526eed267";
-      sha256 = "18wklbvx632d106wbnkh06qpvkkh6zdxsgp5cvrqwfk73scwkgh5";
+      rev = "a7e3219de8f603aaec35b30027778aa417fcb691";
+      sha256 = "1dq369s2bavwkv59cklbjz2zr6vk5ahqs53x1pj0l1xx3rg9h3aq";
     };
     dependencies = [];
 
   };
 
   vim-snippets = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-snippets-2016-10-04";
+    name = "vim-snippets-2016-11-05";
     src = fetchgit {
       url = "git://github.com/honza/vim-snippets";
-      rev = "0acb605c5fa6058403fb2510c807b17b9a27d460";
-      sha256 = "0jdjcqigsv6dsvpc4zbavpwhx71f1g84zmwysgvsyraiqdiakq7z";
+      rev = "93c3241c79886d027c802c93804e597f5b9d742f";
+      sha256 = "0m0k2czyhf9lwla4pyzf6jrb0h1xclcww1pqwnmbf1g10ns7n2zh";
     };
     dependencies = [];
 
   };
 
   vim-webdevicons = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-webdevicons-2016-10-01";
+    name = "vim-webdevicons-2016-11-06";
     src = fetchgit {
       url = "git://github.com/ryanoasis/vim-devicons";
-      rev = "77bf4cef436955fb40719526746f3ba718c6fa36";
-      sha256 = "0i3rdz08xs8nia0n0m9xd2hdipnb8khrr9zb3bxvhvzd32rfqfv5";
+      rev = "4fbf39a8984ed9a450b5cd078d65955de472bace";
+      sha256 = "0m549vm5qzk1hiixf4p740fkqw58y46pdimb5jhpm484sqyggvj5";
     };
     dependencies = [];
 
@@ -2029,35 +2051,15 @@ rec {
   };
 
   vundle = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vundle-2016-08-05";
+    name = "vundle-2016-10-22";
     src = fetchgit {
       url = "git://github.com/gmarik/vundle";
-      rev = "fef1c2f31862c44cf5295ef86c086efba4af20a9";
-      sha256 = "18prk9axxj418hjh1yflijww39bgbvf3vq7z6a1501wq88d7z8zs";
+      rev = "88688fe453038ac1ac26e31646cfbec50fca2fb7";
+      sha256 = "1i46xjn0zklcrdp4yf856jpl7lwf14x4y67qhnc41q12rcvimvr5";
     };
     dependencies = [];
 
   };
 
-  auto-pairs = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "auto-pairs-2016-07-17";
-    src = fetchgit {
-      url = "git://github.com/jiangmiao/auto-pairs";
-      rev = "1b3a1efb078fdf74d4013308b63de57dfda0cc8e";
-      sha256 = "1g5gb9xvc9xw3rxg8p4w3qcsdl3xfpi5ax380916aq237kmrnzdk";
-    };
-    dependencies = [];
-
-  };
 
-  editorconfig-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "editorconfig-vim-2016-07-16";
-    src = fetchgit {
-      url = "git://github.com/editorconfig/editorconfig-vim";
-      rev = "a459b8cfef00100da40fd69c8ae92c4d1e63e1d2";
-      sha256 = "03slzk7jgr348f59pxghmd9giwla63lxmwvripg99zrlgl0pvp5g";
-    };
-    dependencies = [];
-
-  };
 }
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index bebfbd1b7c02..099b4c12ff98 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -2,7 +2,6 @@
 "CheckAttach"
 "Gist"
 "Hoogle"
-"Rename"
 "Solarized"
 "Supertab"
 "Syntastic"
@@ -106,6 +105,7 @@
 "github:vim-pandoc/vim-pandoc-after"
 "github:vim-pandoc/vim-pandoc-syntax"
 "github:vim-scripts/Colour-Sampler-Pack"
+"github:vim-scripts/Rename"
 "github:vim-scripts/a.vim"
 "github:vim-scripts/align"
 "github:vim-scripts/changeColorScheme.vim"
