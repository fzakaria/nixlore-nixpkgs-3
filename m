From: "wedens" <kirill.wedens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: 0.10.8 -> 0.11.0
Date: Mon, 16 Nov 2015 07:22:51 +0000
Message-ID: <11044.patch.caedaf2f2788@nixpkgs.nixlore.dev>
In-Reply-To: <11044@nixpkgs.nixlore.dev>
References: <11044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11044/commits/caedaf2f2788c22e03e2c7c7242124fd02409add
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #10418
---
 pkgs/top-level/go-packages.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 700a07cb73bb..bc8edb2b9901 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -668,14 +668,18 @@ let
   };
 
   fzf = buildFromGitHub {
-    rev = "0.10.8";
+    rev = "0.11.0";
     owner = "junegunn";
     repo = "fzf";
-    sha256 = "0dkf2qb9k7x97lph6y45hmqqig4jkcg176c6jkf2r5866dydq549";
+    sha256 = "1jcvfdglmrsh7z6lasj2i7l3cwqd0ijhv5ywafmr7m1rn90nj1pf";
 
     buildInputs = [
       crypto ginkgo gomega junegunn.go-runewidth go-shellwords pkgs.ncurses text
     ];
+
+    postInstall= ''
+      cp $src/bin/fzf-tmux $bin/bin
+    '';
   };
 
   g2s = buildFromGitHub {
