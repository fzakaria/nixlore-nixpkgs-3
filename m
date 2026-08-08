From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/45] vimPlugins.vim-slime-cells: init at 0-unstable-2022-11-17
Date: Sat, 08 Aug 2026 19:58:51 +0000
Message-ID: <550583.patch.d25f0f94bd79@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/d25f0f94bd79205194c25b67a48734a57d4358e2
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Klafyvel/vim-slime-cells
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c7ce75c5a4b2..7e5aab2dae49 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -24316,6 +24316,20 @@ final: prev: {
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
index 9e87b1c7cce7..9a6a69e52665 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5710,6 +5710,10 @@ assertNoAdditions {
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
index 09f79f7f04f7..d146b2249d0b 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1735,6 +1735,7 @@ https://github.com/ivalkeen/vim-simpledb/,,
 https://github.com/junegunn/vim-slash/,,
 https://github.com/tpope/vim-sleuth/,,
 https://github.com/jpalardy/vim-slime/,,
+https://github.com/Klafyvel/vim-slime-cells/,,
 https://github.com/mzlogin/vim-smali/,,
 https://github.com/t9md/vim-smalls/,,
 https://github.com/Industrial/vim-smartbd/,,
