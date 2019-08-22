From: "Dave Nicponski" <dave.nicponski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimplugin-unison-syntax: init at 1.0M1c
Date: Thu, 22 Aug 2019 02:57:33 +0000
Message-ID: <67229.patch.c9b13ee17a7d@nixpkgs.nixlore.dev>
In-Reply-To: <67229@nixpkgs.nixlore.dev>
References: <67229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67229/commits/c9b13ee17a7d74b9e1d6a1e3160e8c0e6a7948be
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 0c0a883f80a0..3df87085c772 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -260,6 +260,18 @@ self: super: {
       };
     });
 
+  unisonSyntax = buildVimPluginFrom2Nix {
+    pname = "unison-syntax";
+    version = "2019-08-21";
+    src = fetchFromGitHub {
+      owner = "unisonweb";
+      repo = "unison";
+      rev = "08effd4535d2f388d9548ed238755bb38d48175b";
+      sha256 = "0kbx5h41hsqzmfq6kb2c3p3a59z0xjvwg6ixyv4gs0kwkj7bvdfj";
+    };
+    preInstall = "cd editor-support/vim";
+    meta.maintainers = with stdenv.lib.maintainers; [ virusdave ];
+  };
 
   vimshell-vim = super.vimshell-vim.overrideAttrs(old: {
     dependencies = with super; [ vimproc-vim ];
