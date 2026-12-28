From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.sshfs-nvim: init at 2.1.1
Date: Mon, 28 Dec 2026 13:32:46 +0000
Message-ID: <608483.patch.58590cd36117@nixpkgs.nixlore.dev>
In-Reply-To: <608483@nixpkgs.nixlore.dev>
References: <608483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608483/commits/58590cd36117e91fb9101b23f92daab237ef21b5
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228133246.ZEfY7QNKsEb4MpIx1EI5218qWwIwt8QQ7QA2rAxMrTg@z>

https://github.com/uhs-robert/sshfs.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 471707a3fa9c..c65aef436056 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -16942,6 +16942,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  sshfs-nvim = buildVimPlugin {
+    pname = "sshfs.nvim";
+    version = "2.1.1";
+    src = fetchFromGitHub {
+      owner = "uhs-robert";
+      repo = "sshfs.nvim";
+      tag = "v2.1.1";
+      hash = "sha256-DxV1nVB+OqpFOFAn8MtH4pJc6TCboSD5cQnK+oz9d6g=";
+    };
+    meta.homepage = "https://github.com/uhs-robert/sshfs.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   sslsecure-vim = buildVimPlugin {
     pname = "sslsecure.vim";
     version = "1.1.1";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d1e3aaac203b..c6358784376c 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4293,6 +4293,10 @@ assertNoAdditions {
     nvimSkipModules = [ "spaceman.adapters.telescope" ];
   };
 
+  sshfs-nvim = super.sshfs-nvim.overrideAttrs {
+    runtimeDeps = [ sshfs-fuse ];
+  };
+
   sqlite-lua = super.sqlite-lua.overrideAttrs (
     old:
     let
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e83c3876ee90..c274c793d4f1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1209,6 +1209,7 @@ https://github.com/AndrewRadev/splitjoin.vim/,,
 https://github.com/JavaHello/spring-boot.nvim/,,
 https://github.com/kkharji/sqlite.lua/,,
 https://github.com/srcery-colors/srcery-vim/,,
+https://github.com/uhs-robert/sshfs.nvim/,,
 https://github.com/chr4/sslsecure.vim/,,
 https://github.com/cshuaimin/ssr.nvim/,,
 https://github.com/luukvbaal/stabilize.nvim/,,
