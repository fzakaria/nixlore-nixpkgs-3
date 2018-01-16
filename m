From: "Anders Sildnes" <andsild@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] vim-plugins/tabpagecd init
Date: Tue, 16 Jan 2018 16:19:46 +0000
Message-ID: <33942.patch.c0436f5c0bcf@nixpkgs.nixlore.dev>
In-Reply-To: <33942@nixpkgs.nixlore.dev>
References: <33942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33942/commits/c0436f5c0bcfce684022b312b8d09cc67271eb95
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 019eb8e486c9..ccf22b5a1a84 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -2320,6 +2320,17 @@ rec {
 
   };
 
+  tabpagecd = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "tabpagecd-2013-11-29";
+    src = fetchgit {
+      url = "git://github.com/kana/vim-tabpagecd";
+      rev = "8b71a03a037608fa5918f5096812577cec6355e4";
+      sha256 = "1mr6s2hvsf2a2nkjjvq78c9isfxk2k1ih890w740srbq6ssj0npm";
+    };
+    dependencies = [];
+
+  };
+
   taglist = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "taglist";
     src = fetchurl {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 070110b145b8..5b17b9bd1eae 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -188,6 +188,7 @@
 "sparkup"
 "surround"
 "table-mode"
+"tabpagecd"
 "taglist"
 "tlib"
 "undotree"
