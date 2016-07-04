From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cwebbin: ensure binaries go to the right destddir
Date: Mon, 04 Jul 2016 17:00:47 +0000
Message-ID: <16706.patch.322795ab927a@nixpkgs.nixlore.dev>
In-Reply-To: <16706@nixpkgs.nixlore.dev>
References: <16706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16706/commits/322795ab927abc17b7ae390d9587d6c3d7cc1e02
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/cwebbin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/cwebbin/default.nix b/pkgs/development/tools/misc/cwebbin/default.nix
index 5868663a459c..75a06291b021 100644
--- a/pkgs/development/tools/misc/cwebbin/default.nix
+++ b/pkgs/development/tools/misc/cwebbin/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "MACROSDIR=$(out)/share/texmf/tex/generic/cweb"
     "CWEBINPUTS=$(out)/lib/cweb"
-    "DESTDIR=$(out)/bin"
+    "DESTDIR=$(out)/bin/"
     "MANDIR=$(out)/share/man/man1"
     "EMACSDIR=$(out)/share/emacs/site-lisp"
     "CP=cp"
