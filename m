From: "Lisa Ugray" <lisa.ugray@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins: Add meta.homepage
Date: Tue, 21 Apr 2020 17:29:26 +0000
Message-ID: <85702.patch.7b8b05bfbd81@nixpkgs.nixlore.dev>
In-Reply-To: <85702@nixpkgs.nixlore.dev>
References: <85702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85702/commits/7b8b05bfbd8131b14506dbf2b85c32dedabc3532
X-GitHub-Login: lugray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow determining the source from a nix-env query to disambiguate which
plugin you're using/about to use.
---
 pkgs/misc/vim-plugins/update.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
index c6bf605ee473..84d57133d228 100755
--- a/pkgs/misc/vim-plugins/update.py
+++ b/pkgs/misc/vim-plugins/update.py
@@ -414,6 +414,7 @@ let
       rev = "{plugin.commit}";
       sha256 = "{plugin.sha256}";{submodule_attr}
     }};
+    meta.homepage = "https://github.com/{owner}/{repo}/";
   }};
 """
             )
