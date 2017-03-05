From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vim plugins: Add vim-cpp-enhanced-highlight
Date: Sun, 05 Mar 2017 12:35:09 +0000
Message-ID: <23513.patch.e67c208e077b@nixpkgs.nixlore.dev>
In-Reply-To: <23513@nixpkgs.nixlore.dev>
References: <23513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23513/commits/e67c208e077b0d6be68ce57e01cb97d5482e6a7e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 0618b32a900e..6ed0096d1b0e 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -786,6 +786,16 @@ rec {
     dependencies = [];
   };
 
+  vim-cpp-enhanced-highlight = buildVimPlugin {
+    name = "vim-cpp-enhanced-highlight";
+    src = fetchgit {
+      url = "https://github.com/octol/vim-cpp-enhanced-highlight";
+      rev = "42e8b05f200a22635ac4774fa6c1efd37b0484d6";
+      sha256 = "1sjfnbbgxngq590i51pmmpkp0npkqjsafkcwwc5a4bpprlyq4kbb";
+    };
+    dependencies = [];
+  };
+
   lightline-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
     name = "lightline-vim-2017-02-12";
     src = fetchgit {
