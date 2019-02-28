From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-markdown-composer: init at 2018-11-05
Date: Thu, 28 Feb 2019 07:03:17 +0000
Message-ID: <56510.patch.688cdce0f149@nixpkgs.nixlore.dev>
In-Reply-To: <56510@nixpkgs.nixlore.dev>
References: <56510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56510/commits/688cdce0f1494b170a7640015cb47f954471f0a5
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix    | 24 ++++++++++++++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 25 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 8b7789cf6226..cdd8fcda975c 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -39,6 +39,30 @@ self: super: {
     src = skim.vim;
   };
 
+  vim-markdown-composer = let
+    vim-markdown-composer-bin = rustPlatform.buildRustPackage {
+      name = "vim-markdown-composer-vim";
+      src = super.vim-markdown-composer.src;
+
+      cargoSha256 = "0pjghdk6bfc32v6z6p7nyqmsk8vqzzk3xld6gk8j7m8i19wc0032";
+      buildInputs = stdenv.lib.optionals stdenv.isDarwin [ CoreServices ];
+
+      # FIXME: Use impure version of CoreFoundation because of missing symbols.
+      #   Undefined symbols for architecture x86_64: "_CFURLResourceIsReachable"
+      preConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
+        export NIX_LDFLAGS="-F${CoreFoundation}/Library/Frameworks -framework CoreFoundation $NIX_LDFLAGS"
+      '';
+    };
+  in super.vim-markdown-composer.overrideAttrs(oa: {
+
+    propagatedBuildsInputs = (oa.propagatedBuildsInputs or []) ++ [ vim-markdown-composer-bin ];
+
+    postInstall = ''
+      mkdir -p $out/share/vim-plugins/vim-markdown-composer/target/release/markdown-composer
+      ln -s ${vim-markdown-composer-bin}/bin/markdown-composer $out/share/vim-plugins/vim-markdown-composer/target/release/markdown-composer
+      '';
+  });
+
   LanguageClient-neovim = let
     LanguageClient-neovim-src = fetchurl {
       url = "https://github.com/autozimu/LanguageClient-neovim/archive/0.1.140.tar.gz";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 101ac0a21121..5e6c00ababac 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -64,6 +64,7 @@ enomsg/vim-haskellConcealPlus
 ensime/ensime-vim
 ervandew/supertab
 esneider/YUNOcommit.vim
+euclio/vim-markdown-composer
 farmergreg/vim-lastplace
 fatih/vim-go
 FelikZ/ctrlp-py-matcher
