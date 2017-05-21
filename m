From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rodjek/vim-puppet: init
Date: Sun, 21 May 2017 13:12:40 +0000
Message-ID: <25965.patch.8d2e7c678ba2@nixpkgs.nixlore.dev>
In-Reply-To: <25965@nixpkgs.nixlore.dev>
References: <25965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25965/commits/8d2e7c678ba2791c36f59bfc7ceb140fd6a3f574
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 357 +++++++++++++------------
 pkgs/misc/vim-plugins/vim-plugin-names |   1 +
 2 files changed, 186 insertions(+), 172 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index f647a59e4076..324928b4d8b5 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -113,6 +113,7 @@ rec {
 
   # --- generated packages bellow this line ---
 
+
   CSApprox = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "CSApprox-2013-07-26";
     src = fetchgit {
@@ -180,11 +181,11 @@ rec {
   };
 
   Syntastic = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "Syntastic-2017-04-18";
+    name = "Syntastic-2017-05-15";
     src = fetchgit {
       url = "git://github.com/scrooloose/syntastic";
-      rev = "0bfac45565efa4e94364818b3b0cb2ee46826a0f";
-      sha256 = "1s798kjdms8piq2yf6c8sxmvpp13ddp5d1ghq6fcvwfh5s5k7b2n";
+      rev = "5efeecece3f512076513e8ee1e7444157a16a77b";
+      sha256 = "1dzhgmgbfh9dda72y3d5gb7zjjm2k55wd4z3wy8ixip3cp4mkiqx";
     };
     dependencies = [];
 
@@ -224,11 +225,11 @@ rec {
   };
 
   The_NERD_tree = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "The_NERD_tree-2017-04-12";
+    name = "The_NERD_tree-2017-05-20";
     src = fetchgit {
       url = "git://github.com/scrooloose/nerdtree";
-      rev = "45f4d61f04e7ef33360f7735931da9ea2ebc05e0";
-      sha256 = "1wcfz94q8lv304pdr2721gsalhvns3g9ya4lq1agp2r3m6hfsrw6";
+      rev = "0b84d458d607f0326b7718c92ba20f2627f63342";
+      sha256 = "0gyqaz29ps9hidgnllcpwz91qac9r4xfqb43azgrydzv3j8m7lya";
     };
     dependencies = [];
 
@@ -246,22 +247,22 @@ rec {
   };
 
   VimOutliner = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "VimOutliner-2016-07-22";
+    name = "VimOutliner-2017-05-03";
     src = fetchgit {
       url = "git://github.com/vimoutliner/vimoutliner";
-      rev = "bd80cee8d9df9530c730ec4237de7ebe197b3642";
-      sha256 = "0ynf60vzahif8ccb50kssjk64bh3r8bai3x37n6qb1gi5m61yn3z";
+      rev = "fd2ca709acc161a9e65e75577c2bfefde173401a";
+      sha256 = "13cqhajfz6rag7qwj2rws5gjs1f2jlrb2s30kyjrx227i05vikkn";
     };
     dependencies = [];
 
   };
 
   WebAPI = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "WebAPI-2017-03-13";
+    name = "WebAPI-2017-04-26";
     src = fetchgit {
       url = "git://github.com/mattn/webapi-vim";
-      rev = "54b0c168dfbd3fd4a7d876a3cead1bdaf7810b0a";
-      sha256 = "1mjj87f1sb9kmpkclv9qpbmsf6j6nr536636867k1bis39rahkdg";
+      rev = "e76f2da9a8f292a999a95ae688534f76c2dca9bd";
+      sha256 = "02970g7blj478vid88gayba39rdcm9236nigkrijapyf5rd24zhh";
     };
     dependencies = [];
 
@@ -357,11 +358,11 @@ rec {
   };
 
   fugitive = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "fugitive-2017-04-11";
+    name = "fugitive-2017-05-19";
     src = fetchgit {
       url = "git://github.com/tpope/vim-fugitive";
-      rev = "b2665cc65002c3ebf3aa771bb1b65ea8ef6b57d6";
-      sha256 = "113j1l6hhf37kmja99bqx8jif2b5f04q063arqb0a8fs1sg42mxh";
+      rev = "d6e7e20123ef3892c041e4d9fbaf67a68b144a94";
+      sha256 = "1fq3159pqwmf8z954r6vi0im790idnmgjrgh7raq8walcni72g78";
     };
     dependencies = [];
 
@@ -390,66 +391,66 @@ rec {
   };
 
   vim-autoformat = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-autoformat-2017-04-12";
+    name = "vim-autoformat-2017-05-18";
     src = fetchgit {
       url = "https://github.com/Chiel92/vim-autoformat";
-      rev = "c449c413a9fda26572f614ab8e369c46c065f7ac";
-      sha256 = "0llxgixv14sjajsk4lw41sn7dzjli0z96bl58515m66dld41vqxj";
+      rev = "31c2de23982973737d624e6a473098af100928a2";
+      sha256 = "140nl41pcac3xbw3scj9fmyrlsga4adnsgwn840nmcj1wcc287qh";
     };
     dependencies = [];
 
   };
 
   vim-nix = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-nix-2016-11-02";
+    name = "vim-nix-2017-04-30";
     src = fetchgit {
       url = "https://github.com/LnL7/vim-nix";
-      rev = "b06cccd8ff61149b13d3fc8b7e0d06caa55c9888";
-      sha256 = "0d1wxxijyyl449f81asl9d31kg0wvs3m0fypin172ahgpf3lyar4";
+      rev = "867488a04c2ddc47f0f235f37599a06472fea299";
+      sha256 = "1mwc06z9q45cigyxd0r9qnfs4ph6lbcwx50rf5lmpavakcn3vqir";
     };
     dependencies = [];
 
   };
 
   tsuquyomi = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "tsuquyomi-2017-04-17";
+    name = "tsuquyomi-2017-05-21";
     src = fetchgit {
       url = "https://github.com/Quramy/tsuquyomi";
-      rev = "3610fcded0de1b739e351c02edb2aa26d6946139";
-      sha256 = "1flgd6al8h3wvavp4wy280dxgd2a8pzfwgpkmlvl866mqgam6566";
+      rev = "cdae8ecde529019d50bdf2f25b782e9ee408a7c0";
+      sha256 = "07hadplv29pm6kv3ay6w7a6nwzrmxiwn3fmllgl2vfrnqx82fknx";
     };
     dependencies = [];
 
   };
 
   deoplete-nvim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "deoplete-nvim-2017-04-20";
+    name = "deoplete-nvim-2017-05-20";
     src = fetchgit {
       url = "https://github.com/Shougo/deoplete.nvim";
-      rev = "bda6d16700d8d728ebd5d422d4936a5977c40273";
-      sha256 = "12yq8wh5hcriyzfdxip3jn5l820yd0l58h15axg7fxd0r29jfnks";
+      rev = "493a97d151b6b89993194b442ca5f6d5e969e9f8";
+      sha256 = "1k5ziaqciqif7as4fk2hnc0r8kva3bgvx5zi11k9qg541ixz29s2";
     };
     dependencies = [];
 
   };
 
   Spacegray-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "Spacegray-vim-2017-04-21";
+    name = "Spacegray-vim-2017-05-05";
     src = fetchgit {
       url = "https://github.com/ajh17/Spacegray.vim";
-      rev = "c9e63f8a73a9def97d3b9a6f0a38be488b516ce0";
-      sha256 = "1sdyn5qr7ylfmx4dyvbvndmd34xmi50rh8n5hi50nxmsqxc1mgij";
+      rev = "95a5adbbbba7fb641af847d8666b8cad20431333";
+      sha256 = "10p02n4arml1b4ah0bz754ifvkqnbms4j0wlgzqs5azb20y2kliv";
     };
     dependencies = [];
 
   };
 
   vim-closetag = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-closetag-2017-04-12";
+    name = "vim-closetag-2017-05-13";
     src = fetchgit {
       url = "https://github.com/alvan/vim-closetag";
-      rev = "6cfc98911d904cfcdf1f1eb231d28fbe01c0e02f";
-      sha256 = "0fwly5li52fi1i7qlilinm52d28vmcfwz5di18v369xjjnz1vd47";
+      rev = "52a0747c9e1a52b1aedcace4801657d63462718f";
+      sha256 = "0499cmyq7hs9b5rcnw1xd2w56xyw73qw9v5iqx3c7nsjka46ffys";
     };
     dependencies = [];
 
@@ -467,11 +468,11 @@ rec {
   };
 
   clighter8 = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "clighter8-2017-04-19";
+    name = "clighter8-2017-04-26";
     src = fetchgit {
       url = "https://github.com/bbchung/clighter8";
-      rev = "3ee6c2ed576a381619707e20173fa52e34cc2712";
-      sha256 = "1kmlwz7pjxqhvv72bvd8ip70ds2c2bc8c70912lskyz18gx132bw";
+      rev = "8b892435fda7cb32378c7e49a2064126dbb6b9af";
+      sha256 = "1ixqs1id9q24wwdw1izmznz8yk68pm74336ixhs8lbj9rn8my5gn";
     };
     dependencies = [];
     preFixup = ''
@@ -481,11 +482,11 @@ rec {
   };
 
   neomake = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neomake-2017-04-21";
+    name = "neomake-2017-05-21";
     src = fetchgit {
       url = "https://github.com/benekastah/neomake";
-      rev = "c4ef3148796b349b0a85840b887957e22b2b0163";
-      sha256 = "00s34nrnd8zv7rzyr9ka3gig51mk42nc7c8n4bhvyb33xfy50zsj";
+      rev = "ec599098f76032a9a4d7d504afa2fefb722857ef";
+      sha256 = "184y5l13gb3ax2bpsnwyyy4m3np4w6v886cvx7lpzlihk2w97dp6";
     };
     dependencies = [];
 
@@ -514,11 +515,11 @@ rec {
   };
 
   vim-sort-motion = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-sort-motion-2017-01-28";
+    name = "vim-sort-motion-2017-04-27";
     src = fetchgit {
       url = "https://github.com/christoomey/vim-sort-motion";
-      rev = "dab96e1f4100a559c58f1d0d8e5e400057479f6b";
-      sha256 = "0p8p8nn0q62xm6sc36rwn3dknyk0wpjya21iy9y721vbz1s0l8x7";
+      rev = "9833b22b24b469574178bff4a305472d52bd93b8";
+      sha256 = "1rvg4c89vlhqdy0p76rn51hz5mz7qv5pckdacs5zz3g8rcpqxxwq";
     };
     dependencies = [];
 
@@ -547,11 +548,11 @@ rec {
   };
 
   ctrlp-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "ctrlp-vim-2017-04-09";
+    name = "ctrlp-vim-2017-04-28";
     src = fetchgit {
       url = "https://github.com/ctrlpvim/ctrlp.vim";
-      rev = "1baa289a06dab659eae593910ef05c7d209526be";
-      sha256 = "1sml3hy2agb73rjjxkf8kkb5gkwlpvjn28ihipr12lsvi0ffrs5v";
+      rev = "cbd52e3bdd388afd7accaba6e0aea754f32da271";
+      sha256 = "08d6zrwsdrpjm9az5zdzdx8c27dmnc9flvsfp3ig6yz6jinvwc1x";
     };
     dependencies = [];
 
@@ -569,11 +570,11 @@ rec {
   };
 
   vim-scala = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-scala-2016-08-02";
+    name = "vim-scala-2017-04-29";
     src = fetchgit {
       url = "https://github.com/derekwyatt/vim-scala";
-      rev = "a6a350f7c632d0e640b57f9dcc7e123409a7bcd7";
-      sha256 = "108c5h02vcb3pnr3si8dhwq3mv2pj5d83mj1ljxdk9595xv8j2rp";
+      rev = "e7640f26e56f0be344d60a6098e05d6928fd396d";
+      sha256 = "17gyqzsjjsg48x760qpm31bi169bzq0g80nm88jjkjw75m9jbv2j";
     };
     dependencies = [];
 
@@ -602,33 +603,33 @@ rec {
   };
 
   vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-2016-09-21";
+    name = "vim-2017-05-17";
     src = fetchgit {
       url = "https://github.com/dracula/vim";
-      rev = "926dfbab01128322f6326bdd10de2856b1fa3232";
-      sha256 = "1kqd367qa2dnz3qf10lyw7hacahylc94axc6f6f5nw4cklm1g8yv";
+      rev = "b7e11c087fe2a9e3023cdccf17985704e27b125d";
+      sha256 = "0480bs0df6jkfsi20mksbf5pix9js4mb0dfwwzbfj1c9xk7cn0z2";
     };
     dependencies = [];
 
   };
 
   neco-ghc = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neco-ghc-2016-07-01";
+    name = "neco-ghc-2017-04-30";
     src = fetchgit {
       url = "https://github.com/eagletmt/neco-ghc";
-      rev = "7f02a9c25fb272a87d2be092826e2cd3094c620d";
-      sha256 = "1fcfk45qb96h6y4zb3p0104iyqc85q1synn9ah56zp6hnkkyffbw";
+      rev = "aeb84b9ef05d1c5b0c835365ddcd424930fb0cd2";
+      sha256 = "1yhdrjqw5chq7jgk397swh4axpv6m4aqracyqmx4bb65pzqbwdxl";
     };
     dependencies = [];
 
   };
 
   editorconfig-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "editorconfig-vim-2017-04-18";
+    name = "editorconfig-vim-2017-05-13";
     src = fetchgit {
       url = "https://github.com/editorconfig/editorconfig-vim";
-      rev = "6bd7d2b3f80c73de66644e203ea10f9197c9f88b";
-      sha256 = "0y0rr3mg3s7jrl97z3wjc0q8pjfs6lgnqphkcn8r3xgskyklvy2b";
+      rev = "a069da8426ec5b9fc4d9f83c783c999e9d20f7d0";
+      sha256 = "1zx5a8if3r77dnyidix7j0gi04y4pmmi5kfzlr3kjazj00606l79";
     };
     dependencies = [];
 
@@ -646,11 +647,11 @@ rec {
   };
 
   vim-elixir = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-elixir-2017-04-26";
+    name = "vim-elixir-2017-05-18";
     src = fetchgit {
       url = "https://github.com/elixir-lang/vim-elixir";
-      rev = "e130adfd82f65be838a9c8d9eab1dff797527033";
-      sha256 = "1pxix3vr4ry1r2l7bqmq5hn1iqal970312qvfp40h8bnq792v9d1";
+      rev = "fe7daaaff030e217dffedf53cb5f426099281e3e";
+      sha256 = "09jqbymwf1m0c0wdsq93nryapzjw0fx0hwzzwxvwxygvnx3nvf22";
     };
     dependencies = [];
 
@@ -668,11 +669,11 @@ rec {
   };
 
   vim-localvimrc = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-localvimrc-2017-03-09";
+    name = "vim-localvimrc-2017-03-30";
     src = fetchgit {
       url = "https://github.com/embear/vim-localvimrc";
-      rev = "78ade3384ece2365878dff902399e6e049296957";
-      sha256 = "0msagnpy1d65nk7a6i0fv4xchlrfbzj5lfvlbfqss825z30kysdh";
+      rev = "f2c576cda5a4dfd7a1030564c602dd6ab8589732";
+      sha256 = "10wvglf8dygai0094bwwcilffms0m3y36h2sb46iaqw8yz00d78b";
     };
     dependencies = [];
 
@@ -712,11 +713,11 @@ rec {
   };
 
   vim-go = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-go-2017-04-02";
+    name = "vim-go-2017-05-08";
     src = fetchgit {
       url = "https://github.com/fatih/vim-go";
-      rev = "b4936d89bd1480a864382108b49ebf5d2d16728a";
-      sha256 = "1mfsxdnipfigqmmy9l6md98f1ww9b0663a95xa4l713v66sy60cw";
+      rev = "7fb96896f3a1a41dfb5185336a057341eb7ad151";
+      sha256 = "0g9l68p1xsai2mlgy3lyvilz2s9lsjlgj0jjdinq4fky051fq8d9";
     };
     dependencies = [];
 
@@ -789,22 +790,22 @@ rec {
   };
 
   idris-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "idris-vim-2017-01-27";
+    name = "idris-vim-2017-05-07";
     src = fetchgit {
       url = "https://github.com/idris-hackers/idris-vim";
-      rev = "c9b8066730fd8e62cf20eecf0e2c60f225ff12c8";
-      sha256 = "0nkr2qwykl57xky3dpz40m5gy7s1kjfsgb1kzj7z9jqm6a41m2bb";
+      rev = "7aeb9fc143730a4a52f2635248b5658c64696831";
+      sha256 = "0pg6q16z00g3imnb7d9pb0qv8jvnjipr0shqvlmqy0917rkhlapx";
     };
     dependencies = [];
 
   };
 
   calendar-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "calendar-vim-2017-04-21";
+    name = "calendar-vim-2017-05-19";
     src = fetchgit {
       url = "https://github.com/itchyny/calendar.vim";
-      rev = "0d86fb4b3ec4954c160b23ec14f461e28c9483a8";
-      sha256 = "0133yn9f5wvnph8c03fi22phawp6ahfwwvnml98p2ijwlfdjh99f";
+      rev = "7571c1792b445cce5e98fd7df53b20b98ef28593";
+      sha256 = "08jxdyjy6jsrlmi7d3bwfpd1kmbaz0n7lh8cvmxh99kyymqlpn1m";
     };
     dependencies = [];
 
@@ -822,11 +823,11 @@ rec {
   };
 
   thumbnail-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "thumbnail-vim-2017-04-22";
+    name = "thumbnail-vim-2017-04-24";
     src = fetchgit {
       url = "https://github.com/itchyny/thumbnail.vim";
-      rev = "c124c1f0b79bbcbd4a215abc3f20e162f1ccb7d2";
-      sha256 = "0pqg6albjp4gbdaqr0g1ns78iys7qilfkjglfipfzqsig3wa65wb";
+      rev = "71cb5d48e59fc77149c1d1036ecd9e39f0b46a00";
+      sha256 = "0b25n28ri6n5rrvgfynv8rm5pzzxpnrnj1l3647pf2fjxd2z2rv5";
     };
     dependencies = [];
 
@@ -943,11 +944,11 @@ rec {
   };
 
   fzf-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "fzf-vim-2017-03-18";
+    name = "fzf-vim-2017-05-20";
     src = fetchgit {
       url = "https://github.com/junegunn/fzf.vim";
-      rev = "605d9da5128d551bf57603203a0fed0e8f7d5e57";
-      sha256 = "15dd3a9kypbcxgj7ick2x2dmcal6s5yj1rr98pza7ra0xqwz6pmq";
+      rev = "536b6ace35a16174fa35ea6ae5b27dc5c02469f6";
+      sha256 = "15wcjfla5r18d93vf5mhl6dwglj4a49c0jc0ijh2v8j3ilbjm29y";
     };
     dependencies = [];
 
@@ -1020,22 +1021,22 @@ rec {
   };
 
   vimtex = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vimtex-2017-04-22";
+    name = "vimtex-2017-05-21";
     src = fetchgit {
       url = "https://github.com/lervag/vimtex";
-      rev = "60daab3d8bf74fa27322a8ae3e408402c6dbe114";
-      sha256 = "07s6fx0g0c4q3vk2yflzx7haqcakipjqnz7dypnj0qb18712l8lg";
+      rev = "286036f92ef972f6e5adb1b9865a60d0bed8cf9c";
+      sha256 = "0a2bnnilvkicr67an4rrd1zxhgf497z12r1xfqd65c80j2g63ls2";
     };
     dependencies = [];
 
   };
 
   vim-easymotion = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-easymotion-2017-04-11";
+    name = "vim-easymotion-2017-04-27";
     src = fetchgit {
       url = "https://github.com/lokaltog/vim-easymotion";
-      rev = "f916d602a17dbcb6847ad071f85342c97c93bd80";
-      sha256 = "1w093421k65aw56cb2ifnf1pf8hvx181jd776spssbybms9sdm9l";
+      rev = "d55e7bf515eab93e0b49f6f762bf5b0bf808264d";
+      sha256 = "1dqx8nrw8jcpdnnqmca6yl1y0fdlc64rz9msbsmvp502v98wvhnh";
     };
     dependencies = [];
 
@@ -1090,11 +1091,11 @@ rec {
   };
 
   vim-startify = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-startify-2017-04-22";
+    name = "vim-startify-2017-05-07";
     src = fetchgit {
       url = "https://github.com/mhinz/vim-startify";
-      rev = "664ed502ed405e611019d86154cb4d4a6c230c1d";
-      sha256 = "1g276jpv4yw410y9ycx118n9crzdwzvxacw1vswv507xs1fm7ch7";
+      rev = "1e251fb749640b2f4e6ccb812fccf5ad3ab9fd27";
+      sha256 = "178v9sqfdh51zfdm3wd4njgfm6d99ics6fa5bvm1v7gnj44zjxbj";
     };
     dependencies = [];
 
@@ -1200,22 +1201,22 @@ rec {
   };
 
   vim-watchdogs = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-watchdogs-2016-11-14";
+    name = "vim-watchdogs-2017-05-08";
     src = fetchgit {
       url = "https://github.com/osyo-manga/vim-watchdogs";
-      rev = "455a61a34e6f2f82fda7e6de0fc14fc740a11764";
-      sha256 = "05mqphn2l3f0sa86xq5iw1gmm8l1x8ri26kiw6w40hvdc22xkak5";
+      rev = "fcf1b1bacba95ac9739adb3851c3595136c96d0e";
+      sha256 = "11qldi4p34x8y974ajvv88pw2wjxsrlpx03n846nyhqridgpfsj9";
     };
     dependencies = [];
 
   };
 
   vim-markdown = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-markdown-2017-03-16";
+    name = "vim-markdown-2017-05-10";
     src = fetchgit {
       url = "https://github.com/plasticboy/vim-markdown";
-      rev = "2cd50d2ca657091c6aa787a3847284fb4cceff49";
-      sha256 = "0ivrb7462dglrzmpi3a8na16bhv9bx11bdpa32k34xnypn6ghvy9";
+      rev = "3fcde7215e22913f004c2836fd46ff61746be6db";
+      sha256 = "0ymbs7235zi5hwyzc0vaikb3n6jwj6xarmgjj4lpf4wbsa1212yy";
     };
     dependencies = [];
 
@@ -1233,11 +1234,11 @@ rec {
   };
 
   vim-racer = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-racer-2017-04-18";
+    name = "vim-racer-2017-05-20";
     src = fetchgit {
       url = "https://github.com/racer-rust/vim-racer";
-      rev = "34b7f2a261f1a7147cd87aff564acb17d0172c02";
-      sha256 = "13xcbw7mw3y4jwrjszjyvil9fdhqisf8awah4cx0zs8narlajzqm";
+      rev = "92c3e2b57e60c3d4f0102d1d587ddc762e662f60";
+      sha256 = "0wf74ilkkqjm6s3r329i9w2jgnh5kd2jkswan3bvqc5g14a2ddhl";
     };
     dependencies = [];
 
@@ -1255,11 +1256,22 @@ rec {
   };
 
   vim-grammarous = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-grammarous-2017-04-10";
+    name = "vim-grammarous-2017-05-07";
     src = fetchgit {
       url = "https://github.com/rhysd/vim-grammarous";
-      rev = "b002d67616f959120c9fb0d05783fa7f8a59df8a";
-      sha256 = "0h7jp75a467xggg8yc31q6vqmlpcpw46ch7nj5fx81dls3vb0bbx";
+      rev = "607fc41ebd8dcd1fb00eecde52a3c9e4fbab3c64";
+      sha256 = "0pv9747lkmhwxcdrhbnd28rh6rsslzrf9yqlznhjxqa6z9in81ca";
+    };
+    dependencies = [];
+
+  };
+
+  vim-puppet = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "vim-puppet-2017-04-06";
+    src = fetchgit {
+      url = "https://github.com/rodjek/vim-puppet";
+      rev = "cce0312adcaa15c462aba89057565520c1928685";
+      sha256 = "1cmgmrn534ycw0jc1m8fsrw7qjis2529bvb1jiv5jqqdyff3bw2f";
     };
     dependencies = [];
 
@@ -1277,44 +1289,44 @@ rec {
   };
 
   neoformat = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neoformat-2017-04-22";
+    name = "neoformat-2017-05-14";
     src = fetchgit {
       url = "https://github.com/sbdchd/neoformat";
-      rev = "e65c803f36f08a933b6af0d01b6756e6f71df247";
-      sha256 = "151nyg42zl7qz2nfj9dh71fgmlkfd80hzhdjadl9q8zx7xkhq0dy";
+      rev = "269e644661655d82765ae6c0259bbf084fa1f83b";
+      sha256 = "08r0hjz8dykn19rkprnh8jimj6g1p2pz0gqcj6bal84xk4qky2xb";
     };
     dependencies = [];
 
   };
 
   vim-polyglot = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-polyglot-2017-03-24";
+    name = "vim-polyglot-2017-05-17";
     src = fetchgit {
       url = "https://github.com/sheerun/vim-polyglot";
-      rev = "ef369d45a505403587ea0bae30ce6768ba51398c";
-      sha256 = "1wd6ksvvbak8vncazh49a2jmxq59w1mmrm0jvm47y8wrv300fhk9";
+      rev = "d5b9c4ae84aaa98bdfbf15cba90eeafa5aded091";
+      sha256 = "17crapp8l2d77cpw6ac4a2y3q7ipi11in2jz2169m78y643gbz42";
     };
     dependencies = [];
 
   };
 
   neco-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neco-vim-2017-04-06";
+    name = "neco-vim-2017-04-25";
     src = fetchgit {
       url = "https://github.com/shougo/neco-vim";
-      rev = "c58ce68df75af8928ce9d4c19dab3b3ff7de3fb2";
-      sha256 = "1w56s75891y8p2ng1mgmir58hlckk7ad6mz87xms2kkkx0xbqzl9";
+      rev = "2329ad0a20af61ac104a29d3653e5af24add7077";
+      sha256 = "1mf7xdlarwj2kfx3pbngrvfrzmbjp6k5f6bxl4n1wz9p7wdajap8";
     };
     dependencies = [];
 
   };
 
   neocomplete-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neocomplete-vim-2017-01-08";
+    name = "neocomplete-vim-2017-04-30";
     src = fetchgit {
       url = "https://github.com/shougo/neocomplete.vim";
-      rev = "9617d825c0d4acdb18aec903e9c1c0443058d18b";
-      sha256 = "0a6mhh0ylzgjddlnwqaa5zq4abpv2dhhw7wv7w9lmwa82w31j5ya";
+      rev = "0dbc6e4594db2e7fdd4c71b93e67b51e26c9c258";
+      sha256 = "182hyi43sqy3y37vyjiapv2knz9n4f42x9dr4p10rmgpigp23axg";
     };
     dependencies = [];
 
@@ -1332,22 +1344,22 @@ rec {
   };
 
   neosnippet-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "neosnippet-vim-2017-04-20";
+    name = "neosnippet-vim-2017-04-23";
     src = fetchgit {
       url = "https://github.com/shougo/neosnippet.vim";
-      rev = "c91ac0b67f0f21548aaed093cbd5186b0e106907";
-      sha256 = "0llsars9dyzaqkqk9rs41q9nj0h0gy35gqgbifqll66jnm89wlni";
+      rev = "9996520d6bf1aaee21f66b5eb561c9f0b306216c";
+      sha256 = "0j7z05br2cjdssdks3mac51xmr7js192gy30811nzjizwm2hhcwk";
     };
     dependencies = [];
 
   };
 
   unite-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "unite-vim-2017-02-10";
+    name = "unite-vim-2017-05-17";
     src = fetchgit {
       url = "https://github.com/shougo/unite.vim";
-      rev = "97e634117ff05d3c867d625940da5c7947cebf63";
-      sha256 = "1qc7k5n7whw5z78czhi363fbllj9znz1gqlps096aiwhapfv3m1z";
+      rev = "e9650b32f3803aaa6ea2635137991c86782d63ac";
+      sha256 = "0k5xpp9kfyqbmcckb4l47qglmvcjsmmlhpcq2v543831z1ibcx6l";
     };
     dependencies = [];
 
@@ -1383,11 +1395,11 @@ rec {
   };
 
   gundo-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "gundo-vim-2016-12-16";
+    name = "gundo-vim-2017-05-09";
     src = fetchgit {
       url = "https://github.com/sjl/gundo.vim";
-      rev = "b4f3624d01ffdfd7bdcd2e19128fffe768fe6262";
-      sha256 = "0a18z3yc2fmpaymzlyjkjblxxkjvn83yh64rvidr3nzg262applz";
+      rev = "46c443ee9d5854320eb965a1fdee781ba83a070e";
+      sha256 = "0adk7agzmbfv342zw6lc8jad6yjs1wap4c0ca98s0qm2bs0r1hl2";
     };
     dependencies = [];
 
@@ -1460,11 +1472,11 @@ rec {
   };
 
   vim-dispatch = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-dispatch-2017-04-17";
+    name = "vim-dispatch-2017-04-23";
     src = fetchgit {
       url = "https://github.com/tpope/vim-dispatch";
-      rev = "2ede8329962893ee4bcf512e0bee1b2eeab73618";
-      sha256 = "0ahpcn2la7aalybqs7sza0hqh47lyzzpxgmr1rk5rd4z10rwql70";
+      rev = "64ae8a26b9d8869aab9bef5b92602c8da541c7b7";
+      sha256 = "090qq295iwd8aaggffjysmc37xx9nad25da51dgdhm5jxqv469gp";
     };
     dependencies = [];
 
@@ -1526,11 +1538,11 @@ rec {
   };
 
   youcompleteme = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "youcompleteme-2017-04-12";
+    name = "youcompleteme-2017-05-19";
     src = fetchgit {
       url = "https://github.com/valloric/youcompleteme";
-      rev = "5198fd9a09960b9a1919ef2400007f9bfab33a65";
-      sha256 = "0xawkixjskdb7w9kbbbk6yhqjkglyshir11s5b5bz52nzs2dy9mx";
+      rev = "263bd88bd54278dba94c4d6c43ad5fcde2fcd3bb";
+      sha256 = "1gggbigv7h21di7vxvpk252djhjfhppvjd26dqyhk885d5ddm4m6";
     };
     dependencies = [];
     buildPhase = ''
@@ -1552,22 +1564,22 @@ rec {
   };
 
   vim-airline-themes = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-airline-themes-2017-03-27";
+    name = "vim-airline-themes-2017-05-14";
     src = fetchgit {
       url = "https://github.com/vim-airline/vim-airline-themes";
-      rev = "66c2839bb1126c71a0a2d1da9804161ccd3b78b6";
-      sha256 = "01czd1al7ni88q7mwszlayax6d92bkzr5a5pxssn2080xpv7vqbk";
+      rev = "3a39c85598aae19052aa0e2fe0512c8b228c0136";
+      sha256 = "04bm0civzhvwx059q8hcd4zvg2qzy6qpzq41b86li4hzly32m5yn";
     };
     dependencies = [];
 
   };
 
   vim-pandoc = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-pandoc-2017-04-14";
+    name = "vim-pandoc-2017-04-26";
     src = fetchgit {
       url = "https://github.com/vim-pandoc/vim-pandoc";
-      rev = "455565fb9cfae5ac3ae21c9e8ddf60c9db1e9a61";
-      sha256 = "0vg9z2vnifq52x85pn9nhd7hmwklssbq1cglkbb64adcn4a151k8";
+      rev = "fc209c66e937172efdd6db39ee64fcb3980ce329";
+      sha256 = "19x8hf78833hcg508sn5a4g79h47ynqzzas998rqr2cmmpsc4mzs";
     };
     dependencies = [];
 
@@ -1706,11 +1718,11 @@ rec {
   };
 
   vim-wakatime = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-wakatime-2017-04-22";
+    name = "vim-wakatime-2017-05-18";
     src = fetchgit {
       url = "https://github.com/wakatime/vim-wakatime";
-      rev = "8d3988ce97802a4061417100ee8592c0570e9f93";
-      sha256 = "05i8y586nasxmk8szi309q49543z7wqz3s9xpf16hv16rmv3kj4j";
+      rev = "00443e2b580314b0cdb2bc2be746c44e75030074";
+      sha256 = "0af34wc0fqhn1pb4dcm6ba5gnav7kg3wfchlciymv6pb8zvaqvfb";
     };
     dependencies = [];
     buildInputs = [ python ];
@@ -1763,7 +1775,7 @@ rec {
       sha256 = "0ybd9sg4x8pczvl0hz5azzs2sn4nyc7la9890xh373dv3lyb6gk7";
     };
     dependencies = [];
-    buildInputs = [ python3 ];
+    buildInputs = [ python3 ]; 
     buildPhase = ''
       pushd ./rplugin/python3/deoplete/ujson
       python3 setup.py build --build-base=$PWD/build --build-lib=$PWD/build
@@ -1773,11 +1785,11 @@ rec {
   };
 
   deoplete-jedi = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "deoplete-jedi-2017-04-11";
+    name = "deoplete-jedi-2017-04-26";
     src = fetchgit {
       url = "https://github.com/zchee/deoplete-jedi";
-      rev = "e59fe25c4e09d4a26cca640a42af58178c67c9ff";
-      sha256 = "1dhphmr0q9xfyz61zy0bzm6bh21p7d5q79km7lxq8k3khgdp4xsi";
+      rev = "58354e749d81a55cc7e591beb4b4628b5e3cbd9e";
+      sha256 = "1j5vp6yspnjqnrrfqvhz0xwhc4v1z73y0170nxpxw7xlb80bi05m";
     };
     dependencies = [];
 
@@ -1828,11 +1840,11 @@ rec {
   };
 
   pathogen = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "pathogen-2017-02-13";
+    name = "pathogen-2017-05-03";
     src = fetchgit {
       url = "git://github.com/tpope/vim-pathogen";
-      rev = "020ab25c38f62627c1dab6c7a851176c6ad309f9";
-      sha256 = "19cdb9ach89jx0y9kpz39d41dzq5dfy5l83v8l57jxjq1s4wry55";
+      rev = "0f4710063ecc98d77dc03698c4a917a3215bdf09";
+      sha256 = "1fk9fgprz9nhgz9hk5zjzw5m0sz40fgh74jg19wyp3yrwryhy5dp";
     };
     dependencies = [];
 
@@ -1861,22 +1873,22 @@ rec {
   };
 
   sensible = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "sensible-2017-04-02";
+    name = "sensible-2017-05-09";
     src = fetchgit {
       url = "git://github.com/tpope/vim-sensible";
-      rev = "e57222db3b3236782dc33b7cdbb648528b7377d9";
-      sha256 = "0ww55dcl5n02dla02wr7sq524v1njhm1gch8xxn2v5r4n1x43p8n";
+      rev = "49ee364222dc2a5a00dddf89fd61880e3e39d46a";
+      sha256 = "0x9zn547hzzxjzplr2rkzhydh2y0a4fdkrwmdvw2yp203msyhcjx";
     };
     dependencies = [];
 
   };
 
   sleuth = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "sleuth-2017-04-09";
+    name = "sleuth-2017-05-04";
     src = fetchgit {
       url = "git://github.com/tpope/vim-sleuth";
-      rev = "b6347df73719dea0fb14695eae4d3506ebc4a36c";
-      sha256 = "0i55mpdiia8lbkvn9hxmzm2as2jc6crcv34f29pdkqppmwrvvx87";
+      rev = "0ffa819630678e442fc695c51a75ced640c8a95f";
+      sha256 = "0izyaggk6qx8k1297ki6fan4534hvnnk95hhqy8jngshrq1a46w0";
     };
     dependencies = [];
 
@@ -1948,11 +1960,11 @@ rec {
   };
 
   tlib = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "tlib-2017-04-12";
+    name = "tlib-2017-05-20";
     src = fetchgit {
       url = "git://github.com/tomtom/tlib_vim";
-      rev = "c0a480a3e1208fe73c7551397d79de025b8ac60b";
-      sha256 = "1rf8vrbw0pbg4vdbk4ihfwv246pwa82xa4m061znw0b14zqij84f";
+      rev = "6f9d75b54478bcaab722d33cbec69d8a1fe49f32";
+      sha256 = "1mh2m3c9xi7g650s06qxfpz57g493n0qjq35inad9y62yb1gsidm";
     };
     dependencies = [];
 
@@ -2058,11 +2070,11 @@ rec {
   };
 
   vim-addon-manager = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-addon-manager-2016-12-20";
+    name = "vim-addon-manager-2017-05-07";
     src = fetchgit {
       url = "git://github.com/MarcWeber/vim-addon-manager";
-      rev = "20f75ea1cfa119c61656d71701875c06493180fd";
-      sha256 = "04q1rim08l1ccl7w2764nahhhampvkzzbwnjnnvpb1zgi71ixivy";
+      rev = "2434225ae48e608c2b6ac86c8da1c62209da746f";
+      sha256 = "1fczkd05gir994614qmgscx131isr71bn0rwa6n3vgdbnhasz6bb";
     };
     dependencies = [];
     buildInputs = stdenv.lib.optional stdenv.isDarwin Cocoa;
@@ -2179,11 +2191,11 @@ rec {
   };
 
   vim-airline = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-airline-2017-04-21";
+    name = "vim-airline-2017-05-08";
     src = fetchgit {
       url = "git://github.com/vim-airline/vim-airline";
-      rev = "13bd4701ed8ef57150f2d4f56122cd11ecf39345";
-      sha256 = "1z2ymvqpqzhz35vrcavn52dwzw03jb9vgjvcwqf775v3kpvvd7z4";
+      rev = "466198adc015a9d81e975374d8e206dcf3efd173";
+      sha256 = "1dq47y24dc84dkpgv44jh5n2q5jqm5xvriql81441lbwldyq99ld";
     };
     dependencies = [];
 
@@ -2223,11 +2235,11 @@ rec {
   };
 
   vim-gitgutter = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-gitgutter-2017-04-20";
+    name = "vim-gitgutter-2017-04-28";
     src = fetchgit {
       url = "git://github.com/airblade/vim-gitgutter";
-      rev = "f16cf539a23fc980af1293bebdae61a595baa90c";
-      sha256 = "08dy5va4cz8xiy08klbifxlz4khdqg05v8dvvlr5l774qnqlpaqj";
+      rev = "b803a28f47b26d16f5fe9e747850992c9985c667";
+      sha256 = "024sw99h3s9p3xsg9ih8p4v6m0hkahgl4jgq2jxyd62sc1nhpwbh";
     };
     dependencies = [];
 
@@ -2256,11 +2268,11 @@ rec {
   };
 
   vim-multiple-cursors = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-multiple-cursors-2016-06-03";
+    name = "vim-multiple-cursors-2017-04-29";
     src = fetchgit {
       url = "git://github.com/terryma/vim-multiple-cursors";
-      rev = "51d0717f63cc231f11b4b63ee5b611f589dce1b3";
-      sha256 = "1s06wp4cjdmfvljzd9gz0wawkfcpkj8l2scjdx626ml740pnhmx8";
+      rev = "92d0b8dc446e91984cc4a9722b767f5a28504d47";
+      sha256 = "1a291sswkxv608rfsdpkv6l1b4vqc487jhzwcvgvjbf9x2w0simb";
     };
     dependencies = [];
 
@@ -2289,22 +2301,22 @@ rec {
   };
 
   vim-snippets = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-snippets-2017-04-19";
+    name = "vim-snippets-2017-05-19";
     src = fetchgit {
       url = "git://github.com/honza/vim-snippets";
-      rev = "7b02b74edf5de3d4864b7601fbd83ccc2671d0ba";
-      sha256 = "098yw0a13f09gmhpzzcsvvn6dk0pi6qg5ja6vd3qa0aal68bck8i";
+      rev = "3cb0d29cf55d3d93e0a330819770b4f60e66e39f";
+      sha256 = "112747rfikyixv9m3nfdnwm31bv9v0x4s7fp0j8zkvg9sbcf15nf";
     };
     dependencies = [];
 
   };
 
   vim-webdevicons = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-webdevicons-2017-02-25";
+    name = "vim-webdevicons-2017-05-07";
     src = fetchgit {
       url = "git://github.com/ryanoasis/vim-devicons";
-      rev = "d246037d0da70d80be9699487a95f913316a4c76";
-      sha256 = "0bps527fhhgp06yswxx6rdmrycckm4hzacmrwzll85xg8cqcjwh2";
+      rev = "4a77915b43120e8fade8f40f961a96831a5732bd";
+      sha256 = "02svpilb8vqvd5a8lfbb4ppwaicibb9hcjcq8415vi6dipmj1s7x";
     };
     dependencies = [];
 
@@ -2333,11 +2345,11 @@ rec {
   };
 
   vinegar = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vinegar-2016-06-30";
+    name = "vinegar-2017-05-10";
     src = fetchgit {
       url = "git://github.com/tpope/vim-vinegar";
-      rev = "bd7f7b7929260072864462c04dde3b9f4c5e0d23";
-      sha256 = "09shzlc9dagqlb5558nvm33b4bkk9cy34kp7zgnybphyy72wf31h";
+      rev = "1ed01e2135b0b8158ba289e03c54f63dad9865be";
+      sha256 = "128sdiaxdvjxz67iy0sgaqi54r8sfd5881m1mrp58wc1zgafgfb5";
     };
     dependencies = [];
 
@@ -2353,4 +2365,5 @@ rec {
     dependencies = [];
 
   };
+
 }
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 0241bf015455..a92533cb60f0 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -97,6 +97,7 @@
 "github:racer-rust/vim-racer"
 "github:raichoo/purescript-vim"
 "github:rhysd/vim-grammarous"
+"github:rodjek/vim-puppet"
 "github:rust-lang/rust.vim"
 "github:sbdchd/neoformat"
 "github:sheerun/vim-polyglot"
