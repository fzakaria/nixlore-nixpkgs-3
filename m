From: "Kevin Quick" <kquick@godaddy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Fix install now that tgz release file is used.
Date: Thu, 02 Jul 2015 22:59:36 +0000
Message-ID: <8607.patch.3f580459762a@nixpkgs.nixlore.dev>
In-Reply-To: <8607@nixpkgs.nixlore.dev>
References: <8607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8607/commits/3f580459762abe44c53d1249d1ad75578b0e397b
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/htmlize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/htmlize/default.nix b/pkgs/applications/editors/emacs-modes/htmlize/default.nix
index 11ecab1ade9c..f4a0f2cb72ae 100644
--- a/pkgs/applications/editors/emacs-modes/htmlize/default.nix
+++ b/pkgs/applications/editors/emacs-modes/htmlize/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
      mkdir -p $out/share/emacs/site-lisp
-     cp $src $out/share/emacs/site-lisp/htmlize.el
+     cp htmlize.el $out/share/emacs/site-lisp/
   '';
 
   meta = {
