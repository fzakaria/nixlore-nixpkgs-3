From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fix merge
Date: Sat, 04 Apr 2020 01:11:58 +0000
Message-ID: <84225.patch.08640de414e4@nixpkgs.nixlore.dev>
In-Reply-To: <84225@nixpkgs.nixlore.dev>
References: <84225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84225/commits/08640de414e4fc09f3399219ccc21f9c2b6b9c28
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/deprecated.json |   2 +-
 pkgs/misc/vim-plugins/generated.nix   | 184 +++++++++++++-------------
 pkgs/misc/vim-plugins/update.py       |   9 --
 3 files changed, 93 insertions(+), 102 deletions(-)

diff --git a/pkgs/misc/vim-plugins/deprecated.json b/pkgs/misc/vim-plugins/deprecated.json
index 2af94f5df3dd..218a1ab622fd 100644
--- a/pkgs/misc/vim-plugins/deprecated.json
+++ b/pkgs/misc/vim-plugins/deprecated.json
@@ -15,4 +15,4 @@
         "date": "2020-03-27",
         "new": "YouCompleteMe"
     }
-}
+}
\ No newline at end of file
diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 1df8efc33641..dcc7c8e61444 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -83,12 +83,12 @@ let
 
   ansible-vim = buildVimPluginFrom2Nix {
     pname = "ansible-vim";
-    version = "2020-03-26";
+    version = "2020-03-31";
     src = fetchFromGitHub {
       owner = "pearofducks";
       repo = "ansible-vim";
-      rev = "e700f79de907b86a6436a7cb30266dda5858294c";
-      sha256 = "1sj5cc5gxgcx0y9x1gpx4ynfanjc2j3yngf5biagalp5n8zx7xyq";
+      rev = "a68bacf6103eaa968541d025d7430afbfe9978e3";
+      sha256 = "0mm53jrjncd7yb4gqypnvkp5lqg176pk4753dks84rfcvflpy2dv";
     };
   };
 
@@ -380,12 +380,12 @@ let
 
   coc-git = buildVimPluginFrom2Nix {
     pname = "coc-git";
-    version = "2020-03-11";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc-git";
-      rev = "8a8517c44589cef8c7061e6d352f77627b5a79b4";
-      sha256 = "1qg3mk43wl8shx66nydykdr1vsfx4n5lmgngndwnjjkf1csppg9q";
+      rev = "8e10d4aeaa433a1c3f7a2bd266bd4b9f168d704d";
+      sha256 = "0lbfqd922819lwnibf4fiamzax53b85g4jv47ja4syr53a4hy4jx";
     };
   };
 
@@ -479,12 +479,12 @@ let
 
   coc-metals = buildVimPluginFrom2Nix {
     pname = "coc-metals";
-    version = "2020-03-27";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "ckipp01";
       repo = "coc-metals";
-      rev = "ef174cc9ae348d252b0b4f31bc3c398773c16456";
-      sha256 = "0w07ykc53xqmv71x8capsigyy9ji7fad5qai9l7rvcs254fcxdss";
+      rev = "608e0caa30d2d0a4871221640ed6b6cd995b505b";
+      sha256 = "19qklj15m655a9k15xnwnss3h5yl778pwqa7ci7bz6z2km0mz2pj";
     };
   };
 
@@ -876,12 +876,12 @@ let
 
   dart-vim-plugin = buildVimPluginFrom2Nix {
     pname = "dart-vim-plugin";
-    version = "2020-03-23";
+    version = "2020-03-31";
     src = fetchFromGitHub {
       owner = "dart-lang";
       repo = "dart-vim-plugin";
-      rev = "80205b127847ee64c63591e4a8b26693dbb5c88d";
-      sha256 = "1nzvhi6y0n21rj5pwxkk7ld60w175rjlrfji4rximairb83vsg5q";
+      rev = "4375ab9cc1fe0077c36a9aba5dd7145ce4a2fa6f";
+      sha256 = "03cl55s4f2qa8hwag2w38gfc7mpp6jhy0vx7qsmkn24cqk1jvv2k";
     };
   };
 
@@ -909,12 +909,12 @@ let
 
   defx-nvim = buildVimPluginFrom2Nix {
     pname = "defx-nvim";
-    version = "2020-03-23";
+    version = "2020-03-31";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "defx.nvim";
-      rev = "68eebaa36997f351d1bf36b916b66628034299dd";
-      sha256 = "08p3ywr5r43sy5cb8qz7y6nlfc2p80kjlkdjna4mzvcvfj4cdf9x";
+      rev = "c5d8afe26dabd828fa6b3996cf73162f7603170d";
+      sha256 = "0jcmm3ggh48m51nvs1r7fnwm3kfy10lnxvyns7m5f69yg3xyac5f";
     };
   };
 
@@ -1165,12 +1165,12 @@ let
 
   deoplete-nvim = buildVimPluginFrom2Nix {
     pname = "deoplete-nvim";
-    version = "2020-03-27";
+    version = "2020-04-01";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "deoplete.nvim";
-      rev = "2258b116e81ab308495f94c81077682c39c32280";
-      sha256 = "0d8zy5lhi3knj9vf368xsjhwjbavyp7vvqxpm2gpkav9nica0jsr";
+      rev = "36f83eb5cea68b7abfa31aa5f2cdfb1720502d91";
+      sha256 = "12z1mdgc1zf4haln7r4csvj1njs5d7vxy9z77c4g3jfnhcy1fz1y";
     };
   };
 
@@ -1421,12 +1421,12 @@ let
 
   ghcid = buildVimPluginFrom2Nix {
     pname = "ghcid";
-    version = "2020-03-20";
+    version = "2020-03-30";
     src = fetchFromGitHub {
       owner = "ndmitchell";
       repo = "ghcid";
-      rev = "63b7813cac0e67cba1ace94b42ef1af291e35e47";
-      sha256 = "1p4blbngaxdlacmrqiyxw8y4d0jiws104np68d31mfnvqghylcdy";
+      rev = "c58586cc75286ec76a6026f9ed0e0de407ce4a9a";
+      sha256 = "18576ax01svhd7hqq6shmlp912gvnyvqpxls4ggiglgpnvfy1fsz";
     };
   };
 
@@ -2049,12 +2049,12 @@ let
 
   neco-vim = buildVimPluginFrom2Nix {
     pname = "neco-vim";
-    version = "2019-11-18";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "neco-vim";
-      rev = "5be295ef60f0e3234164ef822a7471389a7035c5";
-      sha256 = "1y73hyb82vs3wcbv02k9n4krvmyn1yhp1mh88jslhcniql2nnj2a";
+      rev = "ea84ff5199e618a7483a1f62d3a3d1e4d2721a3d";
+      sha256 = "12dq92xn6rls9wjhkgxvagvr49rdi4fyp4mhr3818251z4gqs6vq";
     };
   };
 
@@ -2137,12 +2137,12 @@ let
 
   neosnippet-vim = buildVimPluginFrom2Nix {
     pname = "neosnippet-vim";
-    version = "2020-03-28";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "neosnippet.vim";
-      rev = "3c84bf6969df5b0ee7c53d62313dd3fa2cfb3622";
-      sha256 = "027y3cls9gq5gd1g1bqxf1n8h7j5ay27wffryykikwdj1n9aw0di";
+      rev = "3aaf5e763410f57916227da407fd90726e19a612";
+      sha256 = "0zkw2q2s7756p4xgf49v4lj8lrzw35x81h1wzia7d9k92d7ivwca";
     };
   };
 
@@ -2159,12 +2159,12 @@ let
 
   neoterm = buildVimPluginFrom2Nix {
     pname = "neoterm";
-    version = "2020-03-16";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "kassio";
       repo = "neoterm";
-      rev = "ee8bba435bed2ecadafb97ff00c2b7b07eedc1b4";
-      sha256 = "190k2b0nzkkpakkfwbhmnh5q0b9vj882lvvnzw6dyiq5w5z59pxb";
+      rev = "65fbb0e3b1e63186bc8e27470c50721274c81a1d";
+      sha256 = "0y99iaj7fyqax0g1gyqv3z58i7b2zc6399rczjbfzhf2ii1qkwk7";
     };
   };
 
@@ -2214,12 +2214,12 @@ let
 
   nerdtree = buildVimPluginFrom2Nix {
     pname = "nerdtree";
-    version = "2020-03-26";
+    version = "2020-04-01";
     src = fetchFromGitHub {
       owner = "preservim";
       repo = "nerdtree";
-      rev = "343508e9fd981928f1e830c71c9d8b2a54edb7dd";
-      sha256 = "1qvm6in4pv9xqcfq550wrssiz5lmgaf8vac8b5jm2cxxrgciig2l";
+      rev = "832bbaa729da2d0e4ccf0e0e45388e0c1ece9ce7";
+      sha256 = "19749a2rsabyg4b22g1krjhb5hznjhb531wmjyk9s4yzivbrclba";
     };
   };
 
@@ -2313,12 +2313,12 @@ let
 
   nvim-lsp = buildVimPluginFrom2Nix {
     pname = "nvim-lsp";
-    version = "2020-03-26";
+    version = "2020-03-31";
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "nvim-lsp";
-      rev = "0bc2ab054b6c2c9a7b146aff3d556c6c57c0b91c";
-      sha256 = "02i6555na832rkn861sqis8bpdsr65hc61p61y57dkly7hxbclc8";
+      rev = "d87c037dd309a2de03739bd866bcbf22fc1d8385";
+      sha256 = "1bsh4fwzy3k6hnhndn0iam0kiyp30ajqw875vk4jqgw3k1n6ashz";
     };
   };
 
@@ -2445,12 +2445,12 @@ let
 
   plantuml-syntax = buildVimPluginFrom2Nix {
     pname = "plantuml-syntax";
-    version = "2019-11-06";
+    version = "2020-03-30";
     src = fetchFromGitHub {
       owner = "aklt";
       repo = "plantuml-syntax";
-      rev = "82ff416ce99cc9f69b1af54b8832eaf6cdbeaea6";
-      sha256 = "1297h9jipfx2xw5dqh1286g2syv5c18g15644lqn11s62skqxd16";
+      rev = "25070c47cae8c7a9d62c8c09a1339e761448fbc4";
+      sha256 = "1x2a1wnxs2qmv2zqgq2bmwskdp1i4ga0yjxjyziyr96p48m7dcjp";
     };
   };
 
@@ -2676,12 +2676,12 @@ let
 
   rust-vim = buildVimPluginFrom2Nix {
     pname = "rust-vim";
-    version = "2020-03-27";
+    version = "2020-03-31";
     src = fetchFromGitHub {
       owner = "rust-lang";
       repo = "rust.vim";
-      rev = "9e6836f44528312171b21a78d9228c88615f63ae";
-      sha256 = "18nz95qai69d3d2syj58b0v1b9nm6np29f1l4ijfc1ks0vfpjhbm";
+      rev = "ce5f2b1c881de1b2101924dc5a19046399d74db2";
+      sha256 = "0zjzn091js0i76klk9al4gw1l2ads132mjl0nrdhbvl7ilypdajh";
     };
   };
 
@@ -2797,12 +2797,12 @@ let
 
   SpaceCamp = buildVimPluginFrom2Nix {
     pname = "SpaceCamp";
-    version = "2020-03-06";
+    version = "2020-03-31";
     src = fetchFromGitHub {
       owner = "jaredgorski";
       repo = "SpaceCamp";
-      rev = "17b7f8cba9cc83ee684f72cc6f354f0677c0acf5";
-      sha256 = "0rb9dx0lvqvfqyiizfjf812zi0ladjiq5hxjc15rgiw13ivxix0d";
+      rev = "58fc865f83b600ee8906fe35d02749dec6659607";
+      sha256 = "0rv9a6gzn5q2ajsyfvsrybn7hyskckfa7wad4jr8xaylccn5r7x7";
     };
   };
 
@@ -2863,12 +2863,12 @@ let
 
   splitjoin-vim = buildVimPluginFrom2Nix {
     pname = "splitjoin-vim";
-    version = "2020-03-10";
+    version = "2020-03-25";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "splitjoin.vim";
-      rev = "fef5079e9dee55c2cf879ce2a4412fb5dcb40808";
-      sha256 = "1v6cm86klzbmzx2grzxprpxci3001yjfbnwdd1891rfggjlm4wj9";
+      rev = "cff4a68794c9feb2a808998ab637d828795e8595";
+      sha256 = "1mxl01q3gzjq1v5sm0j82x6x5mjx6wa5n2xpn0mxm2ya4iphmnrk";
     };
   };
 
@@ -3205,12 +3205,12 @@ let
 
   verilog_systemverilog-vim = buildVimPluginFrom2Nix {
     pname = "verilog_systemverilog-vim";
-    version = "2019-10-27";
+    version = "2020-04-01";
     src = fetchFromGitHub {
       owner = "vhda";
       repo = "verilog_systemverilog.vim";
-      rev = "22b3d81f9b7146ddf1bd05c1b2f9407af14d3ed7";
-      sha256 = "12z5a4zkrajzdyf31a5l7hlyif5ywj8pab25x98hwqjs38x8lklf";
+      rev = "c6f7ca14554196ae15a5fef9e568d69f04b9ff56";
+      sha256 = "1hx9rgx44dhc449r0j6azkp1bm20n9c3fyb112w277a2jvf0a2c5";
     };
   };
 
@@ -3447,23 +3447,23 @@ let
 
   vim-airline = buildVimPluginFrom2Nix {
     pname = "vim-airline";
-    version = "2020-03-30";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "vim-airline";
       repo = "vim-airline";
-      rev = "29eec37c66fcf44fc6b41793d649b246d4610c24";
-      sha256 = "16fg5vlbadk1ir8rmv1622kmschya8hp7xq362xdx0xkwscdigyx";
+      rev = "23374c491c6577f703cfb333da5340675308deaf";
+      sha256 = "0ixnry5f2mr20mz8dydzlrb42svphz15kmj9jhfnywk83z7hylam";
     };
   };
 
   vim-airline-themes = buildVimPluginFrom2Nix {
     pname = "vim-airline-themes";
-    version = "2020-03-23";
+    version = "2020-04-01";
     src = fetchFromGitHub {
       owner = "vim-airline";
       repo = "vim-airline-themes";
-      rev = "63b66df2851c0851df9e8018f62ed7208f3485de";
-      sha256 = "1zjf05wvlwy21y2gg3x9yiafs94icgddjamlynhl0nl3gisrzssl";
+      rev = "3fb676b8729a98817f561ef1554c0ad1a514c96a";
+      sha256 = "18bfw09ywmw10jiv37iw2ijf46jhj2yw5wndqdgn7k42gy1wk7p6";
     };
   };
 
@@ -3513,12 +3513,12 @@ let
 
   vim-autoformat = buildVimPluginFrom2Nix {
     pname = "vim-autoformat";
-    version = "2020-03-18";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "Chiel92";
       repo = "vim-autoformat";
-      rev = "80bda05d0f5383af0a09b9ca4a2918a23d372f60";
-      sha256 = "1dgqz73cprn2s3xpdfpyjq7bmwjpdrz8b3kf6mwkajgxjl89sv7m";
+      rev = "fcad1e6f57c617b7605474e79f12e77cc19ac0d2";
+      sha256 = "16bzflgx3h0msqbifnca5y0yqgar8m4fla4fpyqhcnp1rq0f3d9m";
     };
   };
 
@@ -3645,12 +3645,12 @@ let
 
   vim-codefmt = buildVimPluginFrom2Nix {
     pname = "vim-codefmt";
-    version = "2020-03-29";
+    version = "2020-04-01";
     src = fetchFromGitHub {
       owner = "google";
       repo = "vim-codefmt";
-      rev = "0bae1b3af0e7e7be6aa4cfb3321cc67757b961b7";
-      sha256 = "18ykdn9cap809w2b1chgmlvpig0a067kjpadl6kd1lh4b68r0as2";
+      rev = "d3d8b8b6d73da3e1b19089f98a85901f0b652e2f";
+      sha256 = "0r20cl6i4k7r2y5d8i3dbrxmn01mlnww2qgvjgmafa8nqd16gl57";
     };
   };
 
@@ -3799,11 +3799,11 @@ let
 
   vim-dadbod = buildVimPluginFrom2Nix {
     pname = "vim-dadbod";
-    version = "2020-01-02";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "tpope";
       repo = "vim-dadbod";
-      rev = "59cc0a16970b92afa1c99182c60e35e01cdaa409";
+      rev = "41fe8e91ea61020f5eee8a1dfeb80e9193a6c832";
       sha256 = "0v3jhp33058cl7raqp59704m5ljsibpi9vs1hsiwwxf2pgdjii3f";
     };
   };
@@ -3832,12 +3832,12 @@ let
 
   vim-dirdiff = buildVimPluginFrom2Nix {
     pname = "vim-dirdiff";
-    version = "2020-03-28";
+    version = "2020-03-31";
     src = fetchFromGitHub {
       owner = "will133";
       repo = "vim-dirdiff";
-      rev = "82e3f231725ae3fc4a8190bceea3ff375aae5269";
-      sha256 = "1zpl7aq6adbxhr2w7an4p1ld5jzjhd7alx3f8c0lk1y9wimwiqwk";
+      rev = "5bf29d8a41b4ec93e6c04b9d4a6c626b408c27c5";
+      sha256 = "0nvhsj12gsjgncpmvg8b1qz675ghfcsib5gj22p7j4l4brih563r";
     };
   };
 
@@ -4173,12 +4173,12 @@ let
 
   vim-gitgutter = buildVimPluginFrom2Nix {
     pname = "vim-gitgutter";
-    version = "2020-03-27";
+    version = "2020-04-01";
     src = fetchFromGitHub {
       owner = "airblade";
       repo = "vim-gitgutter";
-      rev = "7c48aa1e726f73794fff99b4c03f9094565891d7";
-      sha256 = "05qdy64138dkigqqx2r0hsaz81spl3p7r3fick75mcnhmg486r61";
+      rev = "9cdb90b1e1018c480bd1a3606d36c636bf29b5ad";
+      sha256 = "0n0rm7l19j80jbzbfh7c6ifzrivfvzkm65ngjzgk7g3d8z2wqdp6";
     };
   };
 
@@ -4206,12 +4206,12 @@ let
 
   vim-go = buildVimPluginFrom2Nix {
     pname = "vim-go";
-    version = "2020-03-29";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "fatih";
       repo = "vim-go";
-      rev = "24e6f2b622c9f9b9e4cd71feca1ac839655833b1";
-      sha256 = "0f0f1dbssp1s0mgsmc7vfh56w6aqxp8hvyk06d66bn9mkiabpyn9";
+      rev = "c074280f70cc838d113e0d293fabc0a0807cea85";
+      sha256 = "0s2m6sc8rah7vwzhk5w7k3rcgmnw07zb15prza9y1mdhlfrwjb8m";
     };
   };
 
@@ -4647,12 +4647,12 @@ let
 
   vim-ledger = buildVimPluginFrom2Nix {
     pname = "vim-ledger";
-    version = "2019-11-11";
+    version = "2020-03-30";
     src = fetchFromGitHub {
       owner = "ledger";
       repo = "vim-ledger";
-      rev = "fba44d7bab381b2107f9c6db0322282910e98267";
-      sha256 = "1scv9zscvywr40rw6z1v4vsgq8j8mfvp1hxs6ana22wbm0qdwkrf";
+      rev = "47186eb47f543becc34a048a37298954d89bf7c8";
+      sha256 = "0265614sa2d2s3xpzfliq159v7bmdvlc9yyw5c89pqv4b86gjxzf";
     };
   };
 
@@ -5142,12 +5142,12 @@ let
 
   vim-ps1 = buildVimPluginFrom2Nix {
     pname = "vim-ps1";
-    version = "2020-03-15";
+    version = "2020-03-30";
     src = fetchFromGitHub {
       owner = "PProvost";
       repo = "vim-ps1";
-      rev = "2decf51f19834434e34f1a8d79056b7014120ca3";
-      sha256 = "1hph6w6mrlma96ys1nk9v46hscmplkpp2y7xq1ld2bnfs4wab3v8";
+      rev = "9fdf92846fbeb8445e535cf0c5bdb4b1dce4a506";
+      sha256 = "0w98zcjvb64fhd6ahy3cqrs4y7zacak9nzpkkhr03l6zzbqb5kz4";
     };
   };
 
@@ -5175,12 +5175,12 @@ let
 
   vim-python-pep8-indent = buildVimPluginFrom2Nix {
     pname = "vim-python-pep8-indent";
-    version = "2019-05-13";
+    version = "2020-03-20";
     src = fetchFromGitHub {
       owner = "hynek";
       repo = "vim-python-pep8-indent";
-      rev = "b3a7395ce49b13145bbb54b1cdbfe6a33585bfe9";
-      sha256 = "0gkbjcwdizqivsrn0p1gdn1170jimkk1vyxhyr286nb5qxj2n8hh";
+      rev = "60ba5e11a61618c0344e2db190210145083c91f8";
+      sha256 = "1blyhkykfnf4pgfq9hn9l8pq0iqdvig9m4zd8qq9aa9rlm8f0kzh";
     };
   };
 
@@ -5648,12 +5648,12 @@ let
 
   vim-test = buildVimPluginFrom2Nix {
     pname = "vim-test";
-    version = "2020-03-24";
+    version = "2020-03-30";
     src = fetchFromGitHub {
       owner = "janko";
       repo = "vim-test";
-      rev = "560bf9c5f2b4c636d3fbf5dd404dc46d44550941";
-      sha256 = "1zb3vsd8aq02j0s85azi92clkkyhi5apgn02dap5p43sl314f8mr";
+      rev = "8300ee6c26ef022d0aed98f51d31451eb6e598b9";
+      sha256 = "1fzsahg2wi87hn4409qyflq05vg5am7620k395k7svpxxspvrkar";
     };
   };
 
@@ -6088,12 +6088,12 @@ let
 
   vimtex = buildVimPluginFrom2Nix {
     pname = "vimtex";
-    version = "2020-03-29";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "lervag";
       repo = "vimtex";
-      rev = "3d548b1d032371e3affefd4a392b70965a320b69";
-      sha256 = "1qz0l2ny2mk3skxcvc2sjddxgrylcpiyqja2rrvzybn7imn5hiz6";
+      rev = "f780110a1b86593819187d6e1ec17afc9a915128";
+      sha256 = "13a1gz83bdsdrfbh5nqvm083hnq3sz2jrrhlhhm2aw973d4gzpvv";
     };
   };
 
@@ -6132,12 +6132,12 @@ let
 
   vista-vim = buildVimPluginFrom2Nix {
     pname = "vista-vim";
-    version = "2020-03-28";
+    version = "2020-04-02";
     src = fetchFromGitHub {
       owner = "liuchengxu";
       repo = "vista.vim";
-      rev = "10a0f5c53aba5cda0f22bbd63d72a0b149f56242";
-      sha256 = "0as8b6n2h0ml5zilwikry3333lp5hxzrc0f0xky3vxxfdcd4mmkj";
+      rev = "a4b5386879ef9db9a7967571ca4b534311de87e2";
+      sha256 = "0hvz4gawv1222a2sy6v3daqgxzffibdl7ylwx5nw8crclnbxy2d0";
     };
   };
 
diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
index af30a9b6ada7..87f88816f551 100755
--- a/pkgs/misc/vim-plugins/update.py
+++ b/pkgs/misc/vim-plugins/update.py
@@ -505,15 +505,6 @@ def commit(repo: git.Repo, message: str, files: List[Path]) -> None:
         print("no changes in working tree to commit")
 
 
-    try:
-        # synchronous variant for debugging
-        results = list(map(prefetch_with_cache, plugin_names))
-        #pool = Pool(processes=3)
-        #results = pool.map(prefetch_with_cache, plugin_names)
-    finally:
-        cache.store()
-
-
 def get_update(input_file: str, outfile: str, proc: int):
     cache: Cache = Cache(get_current_plugins())
     _prefetch = functools.partial(prefetch, cache=cache)
