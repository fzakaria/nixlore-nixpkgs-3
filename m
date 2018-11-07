From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.gist-vim: gist-vim depends on WebApi
Date: Wed, 07 Nov 2018 19:55:56 +0000
Message-ID: <49881.patch.8bdd30edab8e@nixpkgs.nixlore.dev>
In-Reply-To: <49881@nixpkgs.nixlore.dev>
References: <49881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49881/commits/8bdd30edab8e749916fbb78de52941399ad48e72
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 64fb9ef9693c..39b0246d0d38 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -162,6 +162,10 @@ with generated;
     dependencies = ["self"];
   });
 
+  gist-vim = gist-vim.overrideAttrs(old: {
+    dependencies = ["webapi-vim"];
+  });
+
   gitv = gitv.overrideAttrs(old: {
     dependencies = ["gitv"];
   });
