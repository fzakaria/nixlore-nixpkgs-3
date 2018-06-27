From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.dhall-vim: init at 2018-06-04
Date: Wed, 27 Jun 2018 12:00:01 +0000
Message-ID: <42648.patch.4ab56c8dfa5e@nixpkgs.nixlore.dev>
In-Reply-To: <42648@nixpkgs.nixlore.dev>
References: <42648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42648/commits/4ab56c8dfa5e4f640a29398bb0dcc03188a4806c
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 11 +++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index a94707e1afa7..06047d91b7d5 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -716,6 +716,17 @@ rec {
 
   };
 
+  dhall-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "dhall-vim-2018-06-04";
+    src = fetchgit {
+      url = "https://github.com/vmchale/dhall-vim";
+      rev = "290c2ec86b5c3d35dd3913cbb6ab9d2139074e38";
+      sha256 = "03jhcaz6r2lbd4drc8acc9kv2k0287nzvw7lyl36jjkk3qy4c499";
+    };
+    dependencies = [];
+
+  };
+
   clighter8 = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "clighter8-2018-04-15";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 02988df045f4..0137c2e6b471 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -260,6 +260,7 @@
 "github:vim-scripts/wombat256.vim"
 "github:vim-scripts/YankRing.vim"
 "github:vimwiki/vimwiki"
+"github:vmchale/dhall-vim"
 "github:w0rp/ale"
 "github:wakatime/vim-wakatime"
 "github:wellle/targets.vim"
