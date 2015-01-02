From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duff: fix syntax error causing ugly error message (no failures)
Date: Fri, 02 Jan 2015 21:48:55 +0000
Message-ID: <5536.patch.773c0d2a8190@nixpkgs.nixlore.dev>
In-Reply-To: <5536@nixpkgs.nixlore.dev>
References: <5536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5536/commits/773c0d2a81900b182aa65d8ea861b887c6926901
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/duff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/duff/default.nix b/pkgs/tools/filesystems/duff/default.nix
index d0667da7f60e..894ca2ef28d0 100644
--- a/pkgs/tools/filesystems/duff/default.nix
+++ b/pkgs/tools/filesystems/duff/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     # gettexttize rightly refuses to run non-interactively:
     cp ${gettext}/bin/gettextize .
     substituteInPlace gettextize \
-      --replace "read dummy" "echo (Automatically acknowledged)"
+      --replace "read dummy" "echo '(Automatically acknowledged)' #"
     ./gettextize
     sed 's@po/Makefile.in\( .*\)po/Makefile.in@po/Makefile.in \1@' \
       -i configure.ac
