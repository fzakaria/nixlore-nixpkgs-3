From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.distant-nvim: drop
Date: Mon, 21 Dec 2026 20:56:23 +0000
Message-ID: <605709.patch.aaeec20ac844@nixpkgs.nixlore.dev>
In-Reply-To: <605709@nixpkgs.nixlore.dev>
References: <605709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605709/commits/aaeec20ac844ee8b81ddff88c5978b70ce4b4a13
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/aliases.nix  |  1 +
 .../applications/editors/vim/plugins/generated.nix | 14 --------------
 .../applications/editors/vim/plugins/overrides.nix |  5 -----
 3 files changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index c1529a377f14..963e8d3f8a91 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -43,6 +43,7 @@ mapAliases (
     completion-tabnine = throw "'vimPlugins.completion-tabnine' has been removed, as tabnine has been dropped"; # Added 2026-10-03
     completion-treesitter = throw "'vimPlugins.completion-treesitter' has been archived since 2024-01"; # Added 2025-12-18
     ctags-lsp-nvim = throw "'vimPlugins.ctags-lsp-nvim' has been removed, upstream deleted the repository"; # Added 2026-02-14
+    distant-nvim = throw "'vimPlugins.distant-nvim' has been removed bevause it is unmaintained"; # Added 2026-12-21
     feline-nvim = throw "'vimPlugins.feline-nvim' has been removed: upstream deleted repository. Consider using lualine"; # Added 2025-02-09
     floating-nvim = throw "'vimPlugins.floating-nvim' has been removed: abandoned by upstream. Use popup-nvim or nui-nvim"; # Added 2024-11-26
     fruzzy = throw "'vimPlugins.fruzzy' did not update since 2019-10-28 and uses EOL version of Nim"; # Added 2025-11-12
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e37826c97c3d..b4269482de62 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5432,20 +5432,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  distant-nvim = buildVimPlugin {
-    pname = "distant.nvim";
-    version = "0.1.2-unstable-2024-10-17";
-    src = fetchFromGitHub {
-      owner = "chipsenkbeil";
-      repo = "distant.nvim";
-      rev = "67d6b066e8490725718b79f643966f4eafc7da3c";
-      hash = "sha256-Cbko4HU0i077WbAuERdG4NwCmeIZSk8uYmNl0mOzrO0=";
-    };
-    meta.homepage = "https://github.com/chipsenkbeil/distant.nvim/";
-    meta.license = getLicenseFromSpdxId "Apache-2.0";
-    meta.hydraPlatforms = [ ];
-  };
-
   doki-theme-vim = buildVimPlugin {
     pname = "doki-theme-vim";
     version = "88.1-1.0.0-unstable-2023-01-07";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 7b6703c5a002..e22a09fdd669 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -20,7 +20,6 @@
   dailies,
   dasht,
   deno,
-  distant,
   direnv,
   fzf,
   fzy,
@@ -1392,10 +1391,6 @@ assertNoAdditions {
     '';
   });
 
-  distant-nvim = super.distant-nvim.overrideAttrs {
-    runtimeDeps = [ distant ];
-  };
-
   dotnet-nvim = super.dotnet-nvim.overrideAttrs {
     dependencies = with self; [
       telescope-nvim
