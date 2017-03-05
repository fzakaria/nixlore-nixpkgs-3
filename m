From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vim plugins: Add vim-toml
Date: Sun, 05 Mar 2017 12:35:10 +0000
Message-ID: <23513.patch.d4c6d9a5a2f9@nixpkgs.nixlore.dev>
In-Reply-To: <23513@nixpkgs.nixlore.dev>
References: <23513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23513/commits/d4c6d9a5a2f959b11e85f578a3ac1d938e414dca
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 6ed0096d1b0e..3c915ed369cc 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -786,6 +786,16 @@ rec {
     dependencies = [];
   };
 
+  vim-toml = buildVimPlugin {
+    name = "vim-toml";
+    src = fetchgit {
+      url = "https://github.com/cespare/vim-toml";
+      rev = "00ecc580aef1f7f80779af577b6e2b7a056f260f";
+      sha256 = "16jmk58619qg88s839d5rnhpjxcpdmfq1199d5z2l089x05cw1ad";
+    };
+    dependencies = [];
+  };
+
   vim-cpp-enhanced-highlight = buildVimPlugin {
     name = "vim-cpp-enhanced-highlight";
     src = fetchgit {
