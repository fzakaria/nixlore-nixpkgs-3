From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugis.gist-vim: depend on vimPlugins.WebAPI
Date: Thu, 12 Jul 2018 02:06:59 +0000
Message-ID: <43399.patch.0db2c257531d@nixpkgs.nixlore.dev>
In-Reply-To: <43399@nixpkgs.nixlore.dev>
References: <43399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43399/commits/0db2c257531d99046c1c3885b0ea9bc0a4655e15
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following error when using `:Gist`

```vimL
Gist: require 'webapi', install https://github.com/mattn/webapi-vim
Gist: require 'webapi', install https://github.com/mattn/webapi-vim
E117: Unknown function: gist#Gist
```
---
 pkgs/misc/vim-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 68d0bb69b343..11c1ea6a5ff2 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -1863,7 +1863,7 @@ rec {
       rev = "f0d63579eab7548cf12f979dc52ef5a370ecbe63";
       sha256 = "06nix49j4inxy3rkcv32f4ka89g4crqwfqnrm3b76iwwky8m2p17";
     };
-    dependencies = [];
+    dependencies = ["WebAPI"];
 
   };
 
