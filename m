From: "Nazarii Bardiuk" <nazarii@bardiuk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-typescript: Init at 2019-07-27
Date: Sat, 27 Jul 2019 13:46:35 +0000
Message-ID: <65472.patch.ed62610cc828@nixpkgs.nixlore.dev>
In-Reply-To: <65472@nixpkgs.nixlore.dev>
References: <65472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65472/commits/ed62610cc828507c52ea75bbfd1dbf9c7d3cb58c
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 11 ++++++++++
 pkgs/misc/vim-plugins/overrides.nix    | 29 ++++++++++++++++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 3 files changed, 41 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 14e48b4a6218..7a335a2c6ffe 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -1849,6 +1849,17 @@ let
     };
   };
 
+  nvim-typescript = buildVimPluginFrom2Nix {
+    pname = "nvim-typescript";
+    version = "2019-07-27";
+    src = fetchFromGitHub {
+      owner = "mhartington";
+      repo = "nvim-typescript";
+      rev = "7ce48efd9bd0710d96443c224e8b915d45ae5dd1";
+      sha256 = "0718kivzpva1c32hb1518z7zvxcfsswg4kpl8jn0zkpb02r4pw0g";
+    };
+  };
+
   nvim-yarp = buildVimPluginFrom2Nix {
     pname = "nvim-yarp";
     version = "2019-05-21";
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 0281f9220e9e..1ed0c09c5dfa 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -10,6 +10,7 @@
 , languagetool
 , Cocoa, CoreFoundation, CoreServices
 , buildVimPluginFrom2Nix
+, callPackage, runCommand, nodePackages
 
 # coc-go dependency
 , go
@@ -225,6 +226,34 @@ self: super: {
     dependencies = with super; [ ultisnips ];
   });
 
+  nvim-typescript = let
+    # node2nix dynamically resolves nodeDependencies
+    nvim-typescript-shell = (callPackage (
+      runCommand "nvim-typescript-rplugin.nix" {
+        nativeBuildInputs = [nodePackages.node2nix];
+      } ''
+        mkdir -p $out
+        cd ${super.nvim-typescript.src}/rplugin/node/nvim_typescript
+        node2nix --input package.json \
+                 --lock package-lock.json \
+                 --include-peer-dependencies \
+                 --nodejs-10 \
+                 --development \
+                 --output $out/node-packages.nix \
+                 --node-env $out/node-env.nix \
+                 --composition $out/default.nix
+      ''
+    ) {}).shell;
+  in
+    super.nvim-typescript.overrideAttrs(old: {
+      inherit (nvim-typescript-shell) buildInputs;
+      postInstall = ''
+        cd $out/share/vim-plugins/nvim-typescript/rplugin/node/nvim_typescript
+        cp -r ${nvim-typescript-shell.nodeDependencies}/lib/node_modules node_modules
+        npm run build
+      '';
+    });
+
   sved = let
     # we put the script in its own derivation to benefit the magic of wrapGAppsHook
     svedbackend = stdenv.mkDerivation {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 8fc89a6a69b9..2b373d2759e2 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -206,6 +206,7 @@ megaannum/forms
 megaannum/self
 mfukar/robotframework-vim
 mg979/vim-visual-multi
+mhartington/nvim-typescript
 mhinz/vim-grepper
 mhinz/vim-janah
 mhinz/vim-sayonara
