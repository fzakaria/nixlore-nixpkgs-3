From: "Salar Rahmanian" <code@softinio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins: Update
Date: Sat, 23 Feb 2019 17:10:08 +0000
Message-ID: <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
In-Reply-To: <56250@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250/commits/554ee4e6b868a33acec7c1d9c9c7724417fa66bb
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  5 ----
 pkgs/development/tools/tabnine/default.nix | 30 ++++++++++++----------
 pkgs/misc/vim-plugins/generated.nix        | 30 +++++++++++-----------
 pkgs/misc/vim-plugins/overrides.nix        | 12 ++++-----
 4 files changed, 37 insertions(+), 40 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c439d6c25eb3..3c8c936d93ac 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4762,11 +4762,6 @@
     github = "snyh";
     name = "Xia Bin";
   };
-  softinio = {
-    email = "code@softinio.com";
-    github = "softinio";
-    name = "Salar Rahmanian";
-  };
   solson = {
     email = "scott@solson.me";
     github = "solson";
diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
index af0ed9f9ee7d..9467fde5209c 100644
--- a/pkgs/development/tools/tabnine/default.nix
+++ b/pkgs/development/tools/tabnine/default.nix
@@ -1,36 +1,38 @@
 { stdenv, fetchurl }:
 
 let
-  hashes = {
-    x86_64-linux   = "caa86a00d0ede8485bf855276ac1b2e411a5e99de612696b137ea3519a8e4967";
-    x86_64-darwin  = "eb5ceb534629dcf5d57640bf672ea0d94ac02e264209ab3a29e6bda8a44d3b8f";
-  };
+  platformSpecific = {
+    x86_64-linux = {
+      sha256 = "caa86a00d0ede8485bf855276ac1b2e411a5e99de612696b137ea3519a8e4967";
+      string = "x86_64-unknown-linux-gnu";
+    };
+    x86_64-darwin = {
+      sha256 = "eb5ceb534629dcf5d57640bf672ea0d94ac02e264209ab3a29e6bda8a44d3b8f";
+      string = "x86_64-apple-darwin";
+    };
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported platform");
 in
 stdenv.mkDerivation rec {
-  name = "tabnine-${version}";
+  pname = "tabnine";
   version = "1.0.12";
 
-  platformString =
-    if stdenv.isDarwin then "x86_64-apple-darwin"
-    else if stdenv.isLinux then "x86_64-unknown-linux-gnu"
-    else throw "unsupported platform";
-
   src = fetchurl {
-    url = "https://update.tabnine.com/${version}/${platformString}/TabNine";
-    sha256 = hashes.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+    inherit (platformSpecific) sha256;
+    url = "https://update.tabnine.com/${version}/${platformSpecific.string}/TabNine";
   };
 
-  phases = "installPhase";
+  unpackPhase = "true";
 
   installPhase = ''
     mkdir -p $out/bin
-    cp ${src} $out/bin/TabNine
+    cp $src $out/bin/TabNine
     chmod +x $out/bin/TabNine
   '';
 
   meta = with stdenv.lib; {
     description = "TabNine is the all-language autocompleter. It uses machine learning to provide responsive, reliable, and relevant suggestions.";
     homepage = https://tabnine.com/;
+    # Exchanged emails with author to include in nix. Quote from tabnine author: "Thanks for adding TabNine to NixOS"
     license = stdenv.lib.licenses.unfreeRedistributable;
     maintainers = with maintainers; [ softinio ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 4901055b8435..13ed8b415a78 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -527,12 +527,12 @@ let
 
   deoplete-tabnine = buildVimPluginFrom2Nix {
     pname = "deoplete-tabnine";
-    version = "2019-01-14";
+    version = "2019-04-08";
     src = fetchFromGitHub {
       owner = "tbodt";
       repo = "deoplete-tabnine";
-      rev = "09d2e024ea125aba7ce3aaee373a12a46f02ed1f";
-      sha256 = "0jfj0qh2d5h72jrz8nxjz38a9hyl55p5ddbll8zpw5kk0z9dh3fv";
+      rev = "050a3bfd4f5ff065b1fe864748557b2d7e439b48";
+      sha256 = "0gk6d33v2j3cydvq4678brz0885pd91vj19ivbr7i24ymyhfg9ky";
     };
   };
 
@@ -750,12 +750,12 @@ let
 
   ghcid = buildVimPluginFrom2Nix {
     pname = "ghcid";
-    version = "2019-01-10";
+    version = "2019-04-09";
     src = fetchFromGitHub {
       owner = "ndmitchell";
       repo = "ghcid";
-      rev = "f8c1da12541cef9a1872d316517e78d160b9a84b";
-      sha256 = "0bwcd4k4sl5nhyyk2660p4dd2gr7in1jrzx8z556idzd1pfv96h2";
+      rev = "2f366b31775dbda38ba1d3e9d14c1320459e52ec";
+      sha256 = "11whzv6yxvswwh2s3qiy9y2yab26ic3rs7yxlmkrvbvckfphfyra";
     };
   };
 
@@ -2984,12 +2984,12 @@ let
 
   vim-hug-neovim-rpc = buildVimPluginFrom2Nix {
     pname = "vim-hug-neovim-rpc";
-    version = "2019-02-21";
+    version = "2019-04-08";
     src = fetchFromGitHub {
       owner = "roxma";
       repo = "vim-hug-neovim-rpc";
-      rev = "411b3f293cb41614e1bec154b8440226e0759ca6";
-      sha256 = "0b91qmlcrapxchsp1xjafpiwm08n54pp40bgjm9kni5vxylikls3";
+      rev = "55db7affbc9527464a88fb2d5f133f4994415f10";
+      sha256 = "1zlr761q12ds9z7xazrjfzqzrxd3z1dcxfq0p0vghwngrx8yqgyx";
     };
   };
 
@@ -3645,12 +3645,12 @@ let
 
   vim-rooter = buildVimPluginFrom2Nix {
     pname = "vim-rooter";
-    version = "2018-09-28";
+    version = "2019-02-25";
     src = fetchFromGitHub {
       owner = "airblade";
       repo = "vim-rooter";
-      rev = "d5bb76e31c030e6b9197491ff521eca49332564b";
-      sha256 = "1g1x7pkhalg354i41ch0wf2hmyjd33jsrc14lc8m732wxh65i0wa";
+      rev = "7db12da2d63b6da5cdb968b29788de5e2beec14d";
+      sha256 = "1dw9d69hvgnsjbj5qksbwb70kpnlba5nnygwq0baclnk7k5x1mbp";
     };
   };
 
@@ -3755,12 +3755,12 @@ let
 
   vim-slash = buildVimPluginFrom2Nix {
     pname = "vim-slash";
-    version = "2017-10-26";
+    version = "2019-04-03";
     src = fetchFromGitHub {
       owner = "junegunn";
       repo = "vim-slash";
-      rev = "abfd99fad599af932cb6b97e995bcb59784a9a3b";
-      sha256 = "04khan891kc4ry1x4qp9rc8vyrrgymr8rczjigsr44j039pqik9j";
+      rev = "3bbd704ebc6c423de60729d6af1cb39f9c4220b1";
+      sha256 = "1mfgwq8blj170nvah26c1fa0lvnhrfpcxka3mph6dwyzq08h1j9h";
     };
   };
 
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index eae9a173ef15..170e80a6dbf2 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -4,12 +4,13 @@
 , llvmPackages, rustPlatform
 , xkb-switch, fzf, skim, stylish-haskell
 , python3, boost, icu, ncurses
-, ycmd, rake, curl
+, ycmd, rake
 , gobject-introspection, glib, wrapGAppsHook
 , substituteAll
 , languagetool
 , Cocoa, CoreFoundation, CoreServices
 , buildVimPluginFrom2Nix
+, tabnine
 
 # vim-go denpencies
 , asmfmt, delve, errcheck, godef, golint
@@ -172,12 +173,11 @@ self: super: {
   });
 
   deoplete-tabnine = super.deoplete-tabnine.overrideAttrs(old: {
-    nativeBuildInputs = [ curl ];
-    buildPhase = ''
-      patchShebangs .
-      unset SSL_CERT_FILE
-      ./install.sh
+    postPatch = ''
+      substituteInPlace rplugin/python3/deoplete/sources/tabnine.py \
+        --replace "path = get_tabnine_path(binary_dir)" "path = ${lib.getBin tabnine}/bin/TabNine"
     '';
+    meta.maintainers = with stdenv.lib.maintainers; [ softinio ];
   });
 
   ensime-vim = super.ensime-vim.overrideAttrs(old: {
