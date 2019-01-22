From: "BananchickPasha" <smidy999green@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: added custom aliases
Date: Tue, 22 Jan 2019 18:07:54 +0000
Message-ID: <54476.patch.31e6c7ea0dc1@nixpkgs.nixlore.dev>
In-Reply-To: <54476@nixpkgs.nixlore.dev>
References: <54476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54476/commits/31e6c7ea0dc10abff57798ca78c80c77b3e8e5ce
X-GitHub-Login: BananchickPasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/wrapper.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 7d76bc1fd1a0..1e3769f494d4 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -19,6 +19,7 @@ let
     , vimAlias ? false
     , viAlias ? false
     , configure ? {}
+    , customAlias ? ""
   }:
   let
 
@@ -90,6 +91,8 @@ let
         ln -s $out/bin/nvim $out/bin/vim
       '' + optionalString viAlias ''
         ln -s $out/bin/nvim $out/bin/vi
+      '' + optionalString (customAlias != "") ''
+        ln -s $out/bin/nvim $out/bin/${customAlias}
       '' + optionalString (configure != {}) ''
         echo "Generating remote plugin manifest"
         export NVIM_RPLUGIN_MANIFEST=$out/rplugin.vim
