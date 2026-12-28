From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.presenterm-nvim: init at 1.5.0-1
Date: Mon, 28 Dec 2026 13:37:03 +0000
Message-ID: <608492.patch.6c3738b733c7@nixpkgs.nixlore.dev>
In-Reply-To: <608492@nixpkgs.nixlore.dev>
References: <608492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608492/commits/6c3738b733c72a03c706cbad6a7c80309fc52b9f
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../editors/vim/plugins/luaPackagePlugins.nix |  1 +
 .../editors/vim/plugins/overrides.nix         |  5 ++++
 .../lua-modules/generated-packages.nix        | 30 +++++++++++++++++++
 4 files changed, 37 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index a6d91c2a715f..37142e00caf9 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -152,6 +152,7 @@ papis.nvim,,,,,5.1,GaetanLepage
 pathlib.nvim,,,,,5.1,
 penlight,,,,,,alerque
 plenary.nvim,https://raw.githubusercontent.com/nvim-lua/plenary.nvim/master/plenary.nvim-scm-1.rockspec,,,,5.1,
+presenterm.nvim,,,,,,
 psl,,,,0.3,,
 rapidjson,,,,,,
 rest.nvim,,,,,5.1,teto
diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index 4ec5208f9ef4..f221017ad312 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -42,6 +42,7 @@ let
     "orgmode"
     "papis-nvim"
     "plenary-nvim"
+    "presenterm-nvim"
     "rest-nvim"
     "rocks-config-nvim"
     "rocks-dev-nvim"
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d1e3aaac203b..49b8273a30cd 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -45,6 +45,7 @@
   openscad,
   openssh,
   openssl,
+  presenterm,
   ranger,
   ripgrep,
   slang-server,
@@ -3930,6 +3931,10 @@ assertNoAdditions {
     dependencies = [ self.plenary-nvim ];
   };
 
+  presenterm-nvim = super.presenterm-nvim.overrideAttrs {
+    runtimeDeps = [ presenterm ];
+  };
+
   PreserveNoEOL = super.PreserveNoEOL.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.vim;
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 8aad3ced7bc4..d1e14282b2a4 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -5598,6 +5598,36 @@ final: prev: {
     }
   ) { };
 
+  presenterm-nvim = callPackage (
+    {
+      buildLuarocksPackage,
+      fetchurl,
+      fetchzip,
+      luaOlder,
+    }:
+    buildLuarocksPackage {
+      pname = "presenterm.nvim";
+      version = "1.5.0-1";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/presenterm.nvim-1.5.0-1.rockspec";
+          sha256 = "13m479s7xabp12883bl4jcx2395glcpsj7xl20v3597jvpcidhp4";
+        }).outPath;
+      src = fetchzip {
+        url = "https://github.com/Piotr1215/presenterm.nvim/archive/v1.5.0.zip";
+        sha256 = "0s8xpl6j47x3z799wp3aw88zm2lahyjxg8p06bjwl9cza31qn3hz";
+      };
+
+      disabled = luaOlder "5.1";
+
+      meta = {
+        homepage = "https://github.com/Piotr1215/presenterm.nvim";
+        license = lib.licenses.mit;
+        description = "neovim plugin for presenterm";
+      };
+    }
+  ) { };
+
   psl = callPackage (
     {
       buildLuarocksPackage,
