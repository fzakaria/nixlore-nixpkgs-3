From: "Anders Sildnes" <andsild@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] vim-plugins/riv init
Date: Tue, 16 Jan 2018 16:19:37 +0000
Message-ID: <33942.patch.565a912cbbca@nixpkgs.nixlore.dev>
In-Reply-To: <33942@nixpkgs.nixlore.dev>
References: <33942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33942/commits/565a912cbbca9c34ef7bd8dff5650a4b980f4cd3
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 804362012865..e5dbc3afee94 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -2232,6 +2232,17 @@ rec {
 
   };
 
+  riv = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "riv-2017-02-07";
+    src = fetchgit {
+      url = "git://github.com/Rykka/riv.vim";
+      rev = "d1efdd92fbb51dc452c61eec54a0ec084f011b4b";
+      sha256 = "18qcglbrixgqk05x34dy2cksaw0dg7n51p48i6zkh5sqspv98zz3";
+    };
+    dependencies = [];
+
+  };
+
   sensible = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "sensible-2017-05-09";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index d5e8e47c078f..ad508ea52aab 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -180,6 +180,7 @@
 "prettyprint"
 "quickfixstatus"
 "rainbow_parentheses"
+"riv"
 "sensible"
 "sleuth"
 "snipmate"
