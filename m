From: "Trolli Schmittlauch" <t.schmittlauch@orlives.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-plugins: add jedi-vim plugin
Date: Thu, 01 Nov 2018 14:30:24 +0000
Message-ID: <49589.patch.18d3332147fb@nixpkgs.nixlore.dev>
In-Reply-To: <49589@nixpkgs.nixlore.dev>
References: <49589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49589/commits/18d3332147fb85278e83bee999b4d375d9bfe5bd
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plugin needs python3 support in vim, but no other addon seems to
care about verifying that vim is built accordingly, so I don't do that
as well.
---
 pkgs/misc/vim-plugins/default.nix      | 13 +++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index efd8f8f541af..915256c2cfb7 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -3414,6 +3414,19 @@ self = rec {
 
   };
 
+  jedi-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "jedi-vim-2018-10-14";
+    src = fetchgit {
+      url = "https://github.com/davidhalter/jedi-vim";
+      rev = "b6dfc5fd49c26d4dbe9f54c814956567a7a9b3a8";
+      sha256 = "11wvynjl1m23vdp4wvirhmm7vnpji5affbyhwz67yjkvh6c42xqa";
+    };
+    dependencies = [];
+    # it'd be nice to check for python3 support in vim, but nobody else seems to care
+    buildInputs = [python3Packages.jedi];
+
+  };
+
 } // lib.optionalAttrs (config.allowAliases or true) (with self; {
 
   # aliasess
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index f2a46ee8a806..7210bf8cf4f0 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -30,6 +30,7 @@
 "github:ctrlpvim/ctrlp.vim"
 "github:dag/vim2hs"
 "github:dannyob/quickfixstatus"
+"github:davidhalter/jedi-vim"
 "github:derekelkins/agda-vim"
 "github:derekwyatt/vim-scala"
 "github:dhruvasagar/vim-table-mode"
