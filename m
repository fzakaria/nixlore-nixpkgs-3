From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vim plugins: Add vim-beancount
Date: Sun, 05 Mar 2017 12:35:11 +0000
Message-ID: <23513.patch.c453af6027da@nixpkgs.nixlore.dev>
In-Reply-To: <23513@nixpkgs.nixlore.dev>
References: <23513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23513/commits/c453af6027dae336bed7b0603ede1de61e4ca154
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 3c915ed369cc..f80faa8e3b35 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -622,6 +622,16 @@ rec {
 
   };
 
+  vim-beancount = buildVimPlugin {
+    name = "vim-beancount";
+    src = fetchgit {
+      url = "https://github.com/nathangrigg/vim-beancount";
+      rev = "548424b59ac5902a07d53a2c984baeb3983c28ca";
+      sha256 = "0jdd2r6qg9kmv29hfwflr3m2wzqysg7aw1ssjw496bfzmwzyn6bx";
+    };
+    dependencies = [];
+  };
+
   vim-elixir = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "vim-elixir-2017-02-21";
     src = fetchgit {
