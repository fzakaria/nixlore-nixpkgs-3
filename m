From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.vim-slime-cells: init at 0-unstable-2022-11-17
Date: Mon, 28 Dec 2026 13:33:33 +0000
Message-ID: <608485.patch.87a2eff4b300@nixpkgs.nixlore.dev>
In-Reply-To: <608485@nixpkgs.nixlore.dev>
References: <608485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608485/commits/87a2eff4b300438a148f6be6420b27dccc313b31
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228133333.EuqBVeZp1jzgTEQ1NmWVikmFaXUvRCpTCuM6IzQs54c@z>

https://github.com/Klafyvel/vim-slime-cells
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 471707a3fa9c..4bdb8236c331 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -24246,6 +24246,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-slime-cells = buildVimPlugin {
+    pname = "vim-slime-cells";
+    version = "0-unstable-2022-11-17";
+    src = fetchFromGitHub {
+      owner = "Klafyvel";
+      repo = "vim-slime-cells";
+      rev = "2252bc83fc0174c8e67bcf9a519edf2d328b8bc9";
+      hash = "sha256-d3+uH+LuIbrBFNp5BCHca2m94RN2asGgzQojC2f6yoQ=";
+    };
+    meta.homepage = "https://github.com/Klafyvel/vim-slime-cells/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-smali = buildVimPlugin {
     pname = "vim-smali";
     version = "0-unstable-2015-11-05";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d1e3aaac203b..e1a2ae1cc0d1 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5695,6 +5695,10 @@ assertNoAdditions {
     };
   });
 
+  vim-slime-cells = super.vim-slime-cells.overrideAttrs {
+    dependencies = [ self.vim-slime ];
+  };
+
   vim-sleuth = super.vim-sleuth.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.vim;
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e83c3876ee90..d472a2aa6d27 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1730,6 +1730,7 @@ https://github.com/ivalkeen/vim-simpledb/,,
 https://github.com/junegunn/vim-slash/,,
 https://github.com/tpope/vim-sleuth/,,
 https://github.com/jpalardy/vim-slime/,,
+https://github.com/Klafyvel/vim-slime-cells/,,
 https://github.com/mzlogin/vim-smali/,,
 https://github.com/t9md/vim-smalls/,,
 https://github.com/Industrial/vim-smartbd/,,
