From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-plugins: add sensible
Date: Sun, 08 Feb 2015 15:17:20 +0000
Message-ID: <6230.patch.f4951338ce2f@nixpkgs.nixlore.dev>
In-Reply-To: <6230@nixpkgs.nixlore.dev>
References: <6230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6230/commits/f4951338ce2fadbee7ef45a2a57fb7db5237a27c
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix      | 9 +++++++++
 pkgs/misc/vim-plugins/vim-plugin-names | 1 +
 2 files changed, 10 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 66d38595d3d5..4a681b85d4be 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -899,6 +899,15 @@ rec {
     dependencies = [];
 
   };
+  "sensible" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
+    name = "sensible";
+    src = fetchgit {
+      url = "git://github.com/tpope/vim-sensible";
+      rev = "b30dcf387af977acfa21732592bfca05598b2188";
+      sha256 = "6a9fc68c3eb0ee500ac59bdbc2c48d98e88a2936ee544f7203fa1a0296002b5f";
+    };
+    dependencies = [];
+  };
   "snipmate" = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "snipmate";
     src = fetchgit {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 3f7e400777bf..c69f91223561 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -53,3 +53,4 @@
 "vim-addon-manager"
 "vim-addon-nix"
 "github:MarcWeber/vim-addon-vim2nix"
+"sensible"
