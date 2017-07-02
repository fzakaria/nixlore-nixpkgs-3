From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: Include fzf shell scripts in output
Date: Sun, 02 Jul 2017 18:35:07 +0000
Message-ID: <27058.patch.a0f9386d53e8@nixpkgs.nixlore.dev>
In-Reply-To: <27058@nixpkgs.nixlore.dev>
References: <27058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27058/commits/a0f9386d53e8a5ff97fe02ebc308c91b718d5a22
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fzf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 55f36b5e4462..9d40077e0d68 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -39,6 +39,7 @@ buildGoPackage rec {
     cp -r $src/man/man1 $man/share/man
     mkdir -p $out/share/vim-plugins
     ln -s $out/share/go/src/github.com/junegunn/fzf $out/share/vim-plugins/${name}
+    cp -R $src/shell $out/share/shell
   '';
 
   meta = with stdenv.lib; {
