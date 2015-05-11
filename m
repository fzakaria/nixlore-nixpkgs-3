From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: update
Date: Mon, 11 May 2015 19:47:45 +0000
Message-ID: <7814.patch.a4fc6eb5968c@nixpkgs.nixlore.dev>
In-Reply-To: <7814@nixpkgs.nixlore.dev>
References: <7814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7814/commits/a4fc6eb5968c18d46a8a2b441b3176c6e5951ddf
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 278 +++++++++++++++---------------
 1 file changed, 140 insertions(+), 138 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 8155d4942fd9..9b1c181c2a47 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -19,6 +19,16 @@ in
 rec {
 
   ### section I: manually mantained plugins
+  airline = vim-airline;
+  alternative = a; # backwards compat, added 2014-10-21
+  command_T = command-t; # backwards compat, added 2014-10-18
+  gitgutter = vim-gitgutter;
+  haskellConceal = haskellconceal; # backwards compat, added 2014-10-18
+  necoGhc = neco-ghc; # backwards compat, added 2014-10-18
+  nerdcommenter = The_NERD_Commenter;
+  stylishHaskell = stylish-haskell; # backwards compat, added 2014-10-18
+  tmuxNavigator = tmux-navigator; # backwards compat, added 2014-10-18
+  youcompleteme = YouCompleteMe;
 
   a = buildVimPlugin {
     name = "a-git-2010-11-06";
@@ -33,8 +43,6 @@ rec {
     };
   };
 
-  airline = vim-airline;
-
   align = buildVimPlugin {
     name = "align-git-2012-08-07";
     src = fetchgit {
@@ -48,27 +56,26 @@ rec {
     };
   };
 
-  alternative = a; # backwards compat, added 2014-10-21
-
   calendar = buildVimPlugin {
-    name = "calendar-git-2015-03-19";
+    name = "calendar-git-2015-04-24";
     src = fetchgit {
       url = "https://github.com/itchyny/calendar.vim.git";
-      rev = "a1b9d1a11e301a25bc48350da833469ef8bb6c9f";
-      sha256 = "a3a8da7890c5eedba72e2def86760b79092b3b5cf2ca3999deda5fa8eddecd49";
+      rev = "4149b7bdbe159d9a7670fea9238fe3acac618d67";
+      sha256 = "4a04a03343f94fcbdb0eca44ba1eef8e1669f31e7aa5bf411e6fca4e5b8cdb30";
     };
     meta = {
-      homepage = https://github.com/itchyny/calendar.vim; 
+      homepage = https://github.com/itchyny/calendar.vim.git; 
       maintainers = [ stdenv.lib.maintainers.jagajaga ];
     };
   };
 
-  command-t = buildVimPlugin rec {
-    name = "command-t-git-2015-01-12";
+
+  command-t = buildVimPlugin {
+    name = "command-t-git-2015-04-29";
     src = fetchgit {
       url = "https://github.com/wincent/Command-T";
-      rev = "13760a725779b65fa0f2ebef51806f3c05a52550";
-      sha256 = "0cb284w1m8sxcc8ph64pm0cvqslpixss593a1ffnx9c09g6d7m8w";
+      rev = "f7344ebbe95c532b2ad01f19877d6d611db0193b";
+      sha256 = "0l0ajdi3dj2w0zfvgy5fkyl8wln6r8x6ikqvr31rxxzkpwmyxmr1";
     };
     buildInputs = [ perl ruby ];
     buildPhase = ''
@@ -79,27 +86,26 @@ rec {
     '';
   };
 
-  command_T = command-t; # backwards compat, added 2014-10-18
-
   easymotion = buildVimPlugin {
-    name = "easymotion-git-2015-02-24";
+    name = "easymotion-git-2015-04-21";
     src = fetchgit {
-      url = "https://github.com/lokaltog/vim-easymotion.git";
-      rev = "8acdfc60e58bb0600ded42a4f752bec6e3b6d882";
-      sha256 = "1177d1c06a16fe7c1e681a729d158a6cacf3fed9c14bd8c4ece35a069f21dc07";
+      url = "https://github.com/lokaltog/vim-easymotion";
+      rev = "9f1c449edfce6d61c7f620e3a9c1389b7b7e334f";
+      sha256 = "ba358f3acc120d9cf1854205bde0fa345d156e7f69a1854987e74bb137889c54";
     };
     meta = {
       homepage = https://github.com/lokaltog/vim-easymotion; 
       maintainers = [ stdenv.lib.maintainers.jagajaga ];
     };
   };
-  
+
+
   eighties = buildVimPlugin {
-    name = "eighties-git-2015-02-12";
+    name = "eighties-git-2015-04-16";
     src = fetchgit {
       url = "https://github.com/justincampbell/vim-eighties";
-      rev = "5d0ebf5424adb8017bec049de0cd51f6fa427281";
-      sha256 = "b4216c805e54f923efcbd8d914f97883f135c989f33e87d2eee69b488b57e747";
+      rev = "d202e6015163bbb4f7c9973f2eac66c2351e8c24";
+      sha256 = "ad7341c8d7ab659b062a67f893962b08596466a6a3a3395f28a4f4031a36eb9c";
     };
     buildPhase = ":";
     meta = with stdenv.lib; {
@@ -112,7 +118,6 @@ rec {
   };
 
 
-  gitgutter = vim-gitgutter;
 
   golang = buildVimPlugin {
     name = "golang-git-2014-08-06";
@@ -153,7 +158,6 @@ rec {
     };
   };
 
-  haskellConceal = haskellconceal; # backwards compat, added 2014-10-18
 
   hasksyn = buildVimPlugin {
     name = "hasksyn-git-2014-09-03";
@@ -222,11 +226,11 @@ rec {
   };
 
   latex-box = buildVimPlugin {
-    name = "latex-box-git-2015-03-05";
+    name = "latex-box-git-2015-05-11";
     src = fetchgit {
-      url = "https://github.com/latex-box-team/latex-box.git";
-      rev = "0992511ad9b250cbe53bccbec3b0cb24feca64ec";
-      sha256 = "8e73020a4ad275dfb8887bfc6a85c8aa059a081feefb680b2fd7c85267137440";
+      url = "https://github.com/latex-box-team/latex-box";
+      rev = "ede8371663e89c6e033f8ae387590422b8ea6dd0";
+      sha256 = "1d0f5244e681cc5c972ad043ebc2b8b5f751ba216ca44d4c07821dcb641c5f3d";
     };
     meta = {
       homepage = https://github.com/latex-box-team/latex-box; 
@@ -248,11 +252,11 @@ rec {
   };
 
   neco-ghc = buildVimPlugin {
-    name = "neco-ghc-git-2015-03-21";
+    name = "neco-ghc-git-2015-04-07";
     src = fetchgit {
-      url = "https://github.com/eagletmt/neco-ghc.git";
-      rev = "7d2c360736679064986925873b8d1e2b1978d9f8";
-      sha256 = "3c4d1b00c79953e56379792a64df036075a456cb10a7b891e1691d04c9f15310";
+      url = "https://github.com/eagletmt/neco-ghc";
+      rev = "a45f4f98ee3f25eaa64a39328c253d4f78cd5fda";
+      sha256 = "50bd8530b435c3ba0e0f01b230d7717074002ec229ddcc0cb20ee59ef2a28d59";
     };
     meta = {
       homepage = https://github.com/eagletmt/neco-ghc; 
@@ -260,14 +264,12 @@ rec {
     };
   };
 
-  necoGhc = neco-ghc; # backwards compat, added 2014-10-18
-
   neocomplete = buildVimPlugin {
-    name = "neocomplete-git-2015-03-24";
+    name = "neocomplete-git-2015-05-11";
     src = fetchgit {
-      url = "https://github.com/Shougo/neocomplete.vim.git";
-      rev = "1ef1c33cfdcae43d8b3c6381c4f54f0e93a17287";
-      sha256 = "5c61629c30906aacc00924ab5aaad720aba0011df348ea8835b6aaa53199550a";
+      url = "https://github.com/Shougo/neocomplete.vim";
+      rev = "425eaacdaa126db647c1fc24c3357e6326c48bdc";
+      sha256 = "bb7dac68562fa5456aad0f993ee2caf962d53425e29659b7c5ae3d33d815a3ed";
     };
     meta = {
       homepage = https://github.com/Shougo/neocomplete.vim; 
@@ -275,12 +277,13 @@ rec {
     };
   };
 
+
   neosnippet = buildVimPlugin {
-    name = "neosnippet-git-2015-01-19";
+    name = "neosnippet-git-2015-05-04";
     src = fetchgit {
-      url = "https://github.com/Shougo/neosnippet.vim.git";
-      rev = "044c9cb8ca46a5e27eec37198990c26fe707b02a";
-      sha256 = "c448fac34e432a496ec1d76e07b478b27e66e6e4ec99c1b3923e66c781b74fc8";
+      url = "https://github.com/Shougo/neosnippet.vim";
+      rev = "48689a972d41256b423aa635dff689868a48e5bd";
+      sha256 = "a46be238526e0e39b4561c9a53351bbb43a5fec3a912bdf0b86ab2f031ccc383";
     };
     meta = {
       homepage = https://github.com/Shougo/neosnippet.vim; 
@@ -288,12 +291,13 @@ rec {
     };
   };
 
+
   neosnippet-snippets = buildVimPlugin {
-    name = "neosnippet-snippets-git-2015-03-25";
+    name = "neosnippet-snippets-git-2015-05-10";
     src = fetchgit {
-      url = "https://github.com/Shougo/neosnippet-snippets.git";
-      rev = "dfa436157c9e72f16f0f0d088fa181b37e226c2f";
-      sha256 = "00a65d1f6a1309acef42c0ca70f333ab355db521319c14db8247be38d28da730";
+      url = "https://github.com/Shougo/neosnippet-snippets";
+      rev = "c35446a74d3a5c11838a96b9f2e3673e56ced384";
+      sha256 = "92be7af28c0a64e8e3f0c5c7973fee36f7401d943ff97bd5deffe3f0e2760e5d";
     };
     meta = {
       homepage = https://github.com/Shougo/neosnippet-snippets; 
@@ -302,27 +306,26 @@ rec {
   };
 
 
-  nerdcommenter = The_NERD_Commenter;
-
   quickrun = buildVimPlugin {
-    name = "quickrun-git-2015-03-26";
+    name = "quickrun-git-2015-05-02";
     src = fetchgit {
-      url = "https://github.com/thinca/vim-quickrun.git";
-      rev = "2d03b3a7405da0e95ff7f6f617843ba9f536395f";
-      sha256 = "803e902a083b79c70ea3f826a89864b8879897cd36a655d9e789a0d651127eb3";
-     };
+      url = "https://github.com/thinca/vim-quickrun";
+      rev = "b40cdc36c3600fd096323d3e08c3bbd5d55ec8a8";
+      sha256 = "32e5870ff9bb7ae3fdd2c279c6580935c0f3cd9b306ce34a9e14b227d59e193b";
+    };
     meta = {
-      homepage = https://github.com/thinca/vim-quickrun;
+      homepage = https://github.com/thinca/vim-quickrun; 
       maintainers = [ stdenv.lib.maintainers.jagajaga ];
     };
   };
 
+
   racer = buildVimPlugin {
-    name = "racer-git-2015-03-23";
+    name = "racer-git-2015-05-04";
     src = fetchgit {
       url = "https://github.com/phildawes/racer";
-      rev = "c6f557bfd9a22d45476651fa95f7d8415ed897a8";
-      sha256 = "697d92e0acbb3a8c1d691eaebc008bec422060df10e3c4cf6fad448b30391852";
+      rev = "bf2373ec08b0be03598283bd610c5b61bdb8738c";
+      sha256 = "938516aef0674053886fcf032faa5ae87d14e4412c77aadd981dbe145a01ae51";
     };
     buildPhase = ''
       find . -type f -not -name 'racer.vim' -exec rm -rf {} \;
@@ -348,19 +351,18 @@ rec {
   };
 
   stylish-haskell = buildVimPlugin {
-    name = "stylish-haskell-git-2014-07-14";
+    name = "stylish-haskell-git-2015-05-10";
     src = fetchgit {
-      url = "https://github.com/nbouscal/vim-stylish-haskell.git";
-      rev = "453fd203aee3d7305ea8e4088ff53bd1f5933d75";
-      sha256 = "c0e5010e1e8e56b179ce500387afb569f051c45b37ce92feb4350f293df96a8c";
-     };
+      url = "https://github.com/nbouscal/vim-stylish-haskell";
+      rev = "c664376ba814de3f87cb7641f90b2c6a9dd53671";
+      sha256 = "12a9aad40112200060c3ee86f96589a264db287bdfeb3eb6fdf0f22a6656a5f6";
+    };
     meta = {
-      homepage = https://github.com/nbouscal/vim-stylish-haskell;
+      homepage = https://github.com/nbouscal/vim-stylish-haskell; 
       maintainers = [ stdenv.lib.maintainers.jagajaga ];
     };
   };
 
-  stylishHaskell = stylish-haskell; # backwards compat, added 2014-10-18
 
   tabmerge = buildVimPlugin {
     name = "tabmerge-git-2010-10-17";
@@ -424,7 +426,6 @@ rec {
     };
   };
 
-  tmuxNavigator = tmux-navigator; # backwards compat, added 2014-10-18
 
   tslime = buildVimPlugin {
     name = "tslime-git-2015-02-10";
@@ -484,11 +485,11 @@ rec {
   };
 
   vimproc = buildVimPlugin {
-    name = "vimproc-git-2015-02-23";
+    name = "vimproc-git-2015-05-10";
     src = fetchgit {
-      url = "https://github.com/shougo/vimproc.vim.git";
-      rev = "0f68bcd93399ecbcde3eaa4efd09107314c9bdee";
-      sha256 = "850cb6d347f4c353782c48533f2dc6e3150a3982dc71efbd5f6b0a921264f939";
+      url = "https://github.com/shougo/vimproc.vim";
+      rev = "421827f0971a62ba3d67e2ed158a7d282c5d05bb";
+      sha256 = "158d6d3990528730dbf699326cfb402c33ab3322e5d7ab6c95d84b0bd6292aee";
     };
     buildInputs = [ which ];
 
@@ -503,12 +504,12 @@ rec {
     };
   };
 
-  vimshell = buildVimPlugin rec {
-    name = "vimshell-git-2015-03-24";
+  vimshell = buildVimPlugin {
+    name = "vimshell-git-2015-05-01";
     src = fetchgit {
       url = "https://github.com/Shougo/vimshell.vim";
-      rev = "41d3ad325852e80588ab57c64433fa338789d6ac";
-      sha256 = "bf76ee252a3cbb121013ce10547cee7d31a64d10c46687ddfaa988e7c5baf095";
+      rev = "4939e10609c434becf6423b2f3876bb9c2be3464";
+      sha256 = "72bc6ca7b8ebcdf1d4617c73fc2688486f71a9f8b8601627fbbada3a4cfb28ca";
     };
     meta = with stdenv.lib; {
       description = "An extreme shell that doesn't depend on external shells and is written completely in Vim script";
@@ -548,14 +549,14 @@ rec {
   };
 
   watchdogs = buildVimPlugin {
-    name = "watchdogs-git-2015-03-20";
+    name = "watchdogs-git-2015-04-16";
     src = fetchgit {
-      url = "https://github.com/osyo-manga/vim-watchdogs.git";
-      rev = "01ba53074fd3bedd81f5aed2dcc4fec092f62ba9";
-      sha256 = "7b363779a0b035a0aaec025653a29e2f4dbd9e1518a34a6e993c43e8ec810d57";
-     };
+      url = "https://github.com/osyo-manga/vim-watchdogs";
+      rev = "5e3d1db592297f7d4c563900a6d224ff559f533e";
+      sha256 = "3d4c9624d86815dd47d7655eb58a703574f2ecb92238ae4e65dc67fc9960820a";
+    };
     meta = {
-      homepage = https://github.com/osyo-manga/vim-watchdogs;
+      homepage = https://github.com/osyo-manga/vim-watchdogs; 
       maintainers = [ stdenv.lib.maintainers.jagajaga ];
     };
   };
@@ -588,13 +589,14 @@ rec {
     };
   };
 
-  YouCompleteMe = buildVimPlugin {
+
+ YouCompleteMe = buildVimPlugin {
+    name = "YouCompleteMe-git-2015-05-07";
     src = fetchgit {
-      rev = "2f8109020644ad28e5cd795c29bc1150f87b3cb4";
       url = "https://github.com/Valloric/YouCompleteMe";
-      sha256 = "15d3dhxan602qxz2wixjf4pjrf210qwa51ckzyjyh5kqak9lx8pi";
-     };
-    name = "youcompleteme-2015-03-27";
+      rev = "295769ccfd304246c1fae847416a2a15771f7d98";
+      sha256 = "04qcbbxm3qhb2f3awhrwprffm3jh54z4ag6r49aa8xk0l9k8i8sp";
+    };
 
     buildInputs = [
       python cmake
@@ -633,7 +635,6 @@ rec {
     };
   };
 
-  youcompleteme = YouCompleteMe;
 
   YUNOcommit = buildVimPlugin {
     name = "YUNOcommit";
@@ -681,7 +682,6 @@ rec {
 
   ### The following derivations are generated by nix#ExportPluginsForNix
 
-
   "Colour_Sampler_Pack" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "Colour_Sampler_Pack";
     src = fetchurl {
@@ -698,11 +698,11 @@ rec {
 
   };
   "Gist" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "Gist-2015-03-25";
+    name = "Gist-2015-05-06";
     src = fetchgit {
       url = "git://github.com/mattn/gist-vim";
-      rev = "22eeb3a72f116818dec0e2f9fe3ea46443141b95";
-      sha256 = "9ecaa593267958c5860d6e34be5fc1e3280da5265a1fb35bdb2904163049325f";
+      rev = "6130b8ee438ad55572c5de1cb974ef824163a1f4";
+      sha256 = "5142abefc6f5eaf5f2cce4f5222782b7d9e1033a3e54db7bca0dcf2bd7575853";
     };
     dependencies = [];
 
@@ -748,11 +748,11 @@ rec {
 
   };
   "Syntastic" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "Syntastic-2015-03-25";
+    name = "Syntastic-2015-05-09";
     src = fetchgit {
       url = "git://github.com/scrooloose/syntastic";
-      rev = "dac07db61758590c71d655ed5403181af4e845a2";
-      sha256 = "96ae43056b79a50c34272f483c5c7a3cf55f5aa8699b319fe9ed5f7ba12ed0d7";
+      rev = "5dba05af4fb9e69472a994bb1228c6b86a47911a";
+      sha256 = "a6f2a77dec55d2bb2abe742e24865d2311c12f030290f31ad9219e4d787a6d3c";
     };
     dependencies = [];
 
@@ -768,11 +768,11 @@ rec {
 
   };
   "Tagbar" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "Tagbar-2015-03-17";
+    name = "Tagbar-2015-05-10";
     src = fetchgit {
       url = "git://github.com/majutsushi/tagbar";
-      rev = "3634e7ab4feeab8ad49166e9e716638c20f1637c";
-      sha256 = "cecbb15e025b300f688a7a67cc886a2e8a8afaf3e8fdca4a4d8ba73dabda8ab2";
+      rev = "399b75256ac7333d7119d11047f6b3aff8fa2828";
+      sha256 = "8562fac0f2d690537b4c1049ba67b440116135167b48b9feb21655c9931b875c";
     };
     dependencies = [];
 
@@ -788,21 +788,21 @@ rec {
 
   };
   "The_NERD_tree" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "The_NERD_tree-2014-11-20";
+    name = "The_NERD_tree-2015-05-06";
     src = fetchgit {
       url = "git://github.com/scrooloose/nerdtree";
-      rev = "3b98a7fcae8f9fff356907171f0406ff8cd28921";
-      sha256 = "deec2ce33249829ae3925478d7d1925ea99e20c37dcc86db7c3bfac4fdc706e0";
+      rev = "a87b1bf3c566c3f80090996a2a2a1201318478a8";
+      sha256 = "4422563a44f14aa008b5e7ef8b7df1f7fc1ffdca1323a3cb1c115409e325a87e";
     };
     dependencies = [];
 
   };
   "UltiSnips" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "UltiSnips-2015-03-05";
+    name = "UltiSnips-2015-05-11";
     src = fetchgit {
       url = "git://github.com/sirver/ultisnips";
-      rev = "1971030b506a8f0e2e0398fb166f21a5341f8c7a";
-      sha256 = "84c07f73ea22a34422c843c5ccb40aa8d3967175ff38ab6155303ba3c039e859";
+      rev = "188e00f7b87297ea7737f9494d531c7073637332";
+      sha256 = "9fb127b32bd0e2ae139b3b6008849f4566cfb1c29087e787570428c770a3430c";
     };
     dependencies = [];
 
@@ -873,11 +873,11 @@ rec {
 
   };
   "fugitive" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "fugitive-2015-02-20";
+    name = "fugitive-2015-03-31";
     src = fetchgit {
       url = "git://github.com/tpope/vim-fugitive";
-      rev = "0095769029709b531d2505ee6ad9907dd9bd72a0";
-      sha256 = "83184b527538d0aac01783074ec29addfa18b62880ec8959dae6e404c6ff3d11";
+      rev = "4cc201cbe3a0c3faa4cde1b82ba941d410e5e81c";
+      sha256 = "f7e79b5e823639d0b9e2c46c29cdae621b22b3bb0c601dce058083877dad2e13";
     };
     dependencies = [];
 
@@ -964,21 +964,21 @@ rec {
 
   };
   "sensible" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "sensible-2014-11-24";
+    name = "sensible-2015-04-04";
     src = fetchgit {
       url = "git://github.com/tpope/vim-sensible";
-      rev = "b30dcf387af977acfa21732592bfca05598b2188";
-      sha256 = "6a9fc68c3eb0ee500ac59bdbc2c48d98e88a2936ee544f7203fa1a0296002b5f";
+      rev = "d0beb8ab42627bea2c747564ca46ec663e3ba0ba";
+      sha256 = "c1893990e7b0b3f409b2ec4f4e1fb7f00f61a5146b94314ad28d86231d3ab6f7";
     };
     dependencies = [];
 
   };
   "snipmate" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "snipmate-2015-03-21";
+    name = "snipmate-2015-04-04";
     src = fetchgit {
       url = "git://github.com/garbas/vim-snipmate";
-      rev = "2079ea5aadaada568f78acfc6b565945625ed97d";
-      sha256 = "47f5d131485f8a57389a0b455c6e83f8f543d71a04cbaa7af594b3abe9099d9f";
+      rev = "2d3e8ddc4424088d8e19c33764fff077f3116f55";
+      sha256 = "fe23f38cf074b12082879256a5c4c16e6f55233e0af0735867b4d5c21b72ff09";
     };
     dependencies = ["vim-addon-mw-utils" "tlib"];
 
@@ -1004,21 +1004,21 @@ rec {
 
   };
   "table-mode" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "table-mode-2015-03-17";
+    name = "table-mode-2015-04-21";
     src = fetchgit {
       url = "git://github.com/dhruvasagar/vim-table-mode";
-      rev = "c0a6d43f2191b841c01cec0638a33a8116f7f920";
-      sha256 = "222532a9803f855b5f261eb311359980625606716c1b9419703b97874554c49d";
+      rev = "cc723fe8cdab054f325292c288103229b0193147";
+      sha256 = "4daee279dc4e9c48af41a70bc45385136fa02546bdc8525f68ce44404db7a84a";
     };
     dependencies = [];
 
   };
   "tlib" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "tlib-2015-02-23";
+    name = "tlib-2015-05-04";
     src = fetchgit {
       url = "git://github.com/tomtom/tlib_vim";
-      rev = "2376d1233e7d1db8157fdc3157278dda7a2c796f";
-      sha256 = "07966a0f2a073ae07e8d2a63a8a265ec0053997721545b41cedff910bcc24de0";
+      rev = "ecf9e08de8b8ed8cf5e1f69f69471b04b7d55652";
+      sha256 = "5d3d5f066b23be90c3c4de54967056378fff931594154c4e5541a3bcd424b795";
     };
     dependencies = [];
 
@@ -1234,11 +1234,11 @@ rec {
 
   };
   "vim-coffee-script" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-coffee-script-2014-10-10";
+    name = "vim-coffee-script-2015-04-20";
     src = fetchgit {
       url = "git://github.com/kchmck/vim-coffee-script";
-      rev = "827e4a38b07479433b619091469a7495a392df8a";
-      sha256 = "89ee4c7cce9f3310be502df6b2dd2e70a715c0b06882afc9c8169fbf58b207d0";
+      rev = "32fe889b8cafd3a4921ef8e6485156453ff58c42";
+      sha256 = "d7162b2546c9949c96811d7a72c17ae2db9871697ee65ed0b1a8f0287d278690";
     };
     dependencies = [];
 
@@ -1252,13 +1252,23 @@ rec {
     };
     dependencies = [];
 
+  };
+  "vim-gista" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "vim-gista-2015-01-29";
+    src = fetchgit {
+      url = "git://github.com/lambdalisue/vim-gista";
+      rev = "e450417a6eaeb99d3982b880507697dce85b7217";
+      sha256 = "a7665dbc63a35d1fe9b7679a498deafb80c8dfb05fced37ac4722212c673f2ec";
+    };
+    dependencies = [];
+
   };
   "vim-gitgutter" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-gitgutter-2015-03-23";
+    name = "vim-gitgutter-2015-05-08";
     src = fetchgit {
       url = "git://github.com/airblade/vim-gitgutter";
-      rev = "8345c35770ffc6fc4088c36406d1e24170aabcc6";
-      sha256 = "f7580832ebfd60f0b7cf05e697ac44e4b59a0f606fe49b7ef392052a50c69ad3";
+      rev = "339f8ba079ed7d465ca442c9032b36bc56c21f61";
+      sha256 = "f306cc7bac8560fe2864161be675545c1023486b950900da8d8c74f98d568e15";
     };
     dependencies = [];
 
@@ -1284,31 +1294,21 @@ rec {
 
   };
   "vim-signature" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-signature-2015-01-12";
+    name = "vim-signature-2015-04-24";
     src = fetchgit {
       url = "git://github.com/kshenoy/vim-signature";
-      rev = "b4ac4f38528313456f98b1a50722cfc9a06bfc45";
-      sha256 = "c065eb81669fd76a8bf6d19e220c85ad07ede73e6a9b3dd12634611146303675";
-    };
-    dependencies = [];
-
-  };
-  "vim-gista" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-gista-2015-01-29";
-    src = fetchgit {
-      url = "git://github.com/lambdalisue/vim-gista";
-      rev = "e450417a6eaeb99d3982b880507697dce85b7217";
-      sha256 = "a7665dbc63a35d1fe9b7679a498deafb80c8dfb05fced37ac4722212c673f2ec";
+      rev = "7586613e5dcfd2f09d32197aa5a10ed025da21f4";
+      sha256 = "0bce1c37adc06a386438e13c6e3e0af5829a13e4e65fbd703234680bc3d769fc";
     };
     dependencies = [];
 
   };
   "vim-snippets" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
-    name = "vim-snippets-2015-03-24";
+    name = "vim-snippets-2015-05-05";
     src = fetchgit {
       url = "git://github.com/honza/vim-snippets";
-      rev = "707f005ccddaa15a0b8c207a7a711b0a9590578a";
-      sha256 = "0c5807b82e18530a6b83f4f1c0010564a1a4b39f687672ab235b95e694095d03";
+      rev = "1327c1ba54c8c367995b536b8cb7d8e7cc7c4c03";
+      sha256 = "fb6a7a2fa0939a64f8bac4411dfa36dc5a6e1385e5016978045614039ab89720";
     };
     dependencies = [];
 
@@ -1346,6 +1346,8 @@ rec {
        url = "http://www.vim.org/scripts/script.php?script_id=2465";
     };
 
+
   };
 
+
 }
