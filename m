From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.vim-instant-markdown: init at 2020-02-27
Date: Sun, 26 Jan 2020 22:10:24 +0000
Message-ID: <78579.patch.e92d6519eaa7@nixpkgs.nixlore.dev>
In-Reply-To: <78579@nixpkgs.nixlore.dev>
References: <78579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78579/commits/e92d6519eaa7cecedcd9f47320c8e0a3878d6471
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/overrides.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 3 files changed, 25 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index f2d5a1c35373..d7ef4cacf433 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -4945,6 +4945,18 @@ let
     meta.homepage = "https://github.com/henrik/vim-indexed-search/";
   };
 
+  vim-instant-markdown = buildVimPluginFrom2Nix {
+    pname = "vim-instant-markdown";
+    version = "2020-02-27";
+    src = fetchFromGitHub {
+      owner = "suan";
+      repo = "vim-instant-markdown";
+      rev = "2d5324edf171dd0cd2e1eb995fd77816ee3bb959";
+      sha256 = "0yw9rdx2f8s8g8d5p2yh485kyg9cy77d7ymf2h32npg8qmm9vrmj";
+    };
+    meta.homepage = "https://github.com/suan/vim-instant-markdown/";
+  };
+
   vim-ipython = buildVimPluginFrom2Nix {
     pname = "vim-ipython";
     version = "2015-06-23";
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index d9a68b90041e..2ad3e584dc09 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -34,6 +34,9 @@
 
 # fruzzy dependency
 , nim
+
+# vim-instant-markdown dependency
+, curl
 }:
 
 self: super: {
@@ -633,6 +636,15 @@ self: super: {
     '';
   });
 
+  vim-instant-markdown = super.vim-instant-markdown.overrideAttrs(old: {
+    dependencies = with super; [ nodePackages.instant-markdown-d curl ];
+    buildPhase = ''
+      substituteInPlace after/ftplugin/markdown/instant-markdown.vim \
+        --replace 'instant-markdown-d' '${nodePackages.instant-markdown-d}/bin/instant-markdown-d' \
+        --replace 'curl' '${curl}/bin/curl'
+    '';
+  });
+
   vim-metamath = super.vim-metamath.overrideAttrs(old: {
     preInstall = "cd vim";
   });
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index e22ddc50ddd1..4afd4fd4f55e 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -452,6 +452,7 @@ solarnz/arcanist.vim
 sonph/onehalf
 stefandtw/quickfix-reflector.vim
 stephpy/vim-yaml
+suan/vim-instant-markdown
 sunaku/vim-dasht
 svermeulen/vim-subversive
 t9md/vim-choosewin
