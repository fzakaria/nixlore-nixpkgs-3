From: "Sam Parkinson" <sam@sam.today>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins: properly document nix-prefetch-git as dependency
Date: Sun, 16 Sep 2018 05:39:15 +0000
Message-ID: <46728.patch.ff8a092b3fec@nixpkgs.nixlore.dev>
In-Reply-To: <46728@nixpkgs.nixlore.dev>
References: <46728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46728/commits/ff8a092b3fec9081462708ad1659800b9f93cd7f
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
index c9ccd2364725..10b5abb2ca87 100755
--- a/pkgs/misc/vim-plugins/update.py
+++ b/pkgs/misc/vim-plugins/update.py
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -p python3 nix -i python3
+#!nix-shell -p python3 nix nix-prefetch-git -i python3
 
 # format:
 # $ nix run nixpkgs.python3Packages.black -c black update.py
