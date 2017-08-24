From: "Leandro Lisboa Penz" <lpenz@lpenz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "gnu global: set path of default gtags.conf in wrapper"
Date: Thu, 24 Aug 2017 20:48:16 +0000
Message-ID: <28551.patch.42d3d6f251d9@nixpkgs.nixlore.dev>
In-Reply-To: <28551@nixpkgs.nixlore.dev>
References: <28551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28551/commits/42d3d6f251d9c6971caee7bd7e8e919a1b6c79c5
X-GitHub-Login: lpenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bd0d64730a90c8447245e415a2d10982ca95ba35.

Setting GTAGSCONF is not an adequate solution as it prevents the use of
it and the way it was done also breaks gtags when it is called by
global.

Fixes NixOS/nixpkgs#26971
---
 pkgs/development/tools/misc/global/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/misc/global/default.nix b/pkgs/development/tools/misc/global/default.nix
index f55130ae1048..35126c85d3fe 100644
--- a/pkgs/development/tools/misc/global/default.nix
+++ b/pkgs/development/tools/misc/global/default.nix
@@ -34,10 +34,8 @@ stdenv.mkDerivation rec {
     cp -v *.el "$out/share/emacs/site-lisp"
 
     wrapProgram $out/bin/gtags \
-      --prefix GTAGSCONF : "$out/share/gtags/gtags.conf" \
       --prefix PYTHONPATH : "$(toPythonPath ${pythonPackages.pygments})"
     wrapProgram $out/bin/global \
-      --prefix GTAGSCONF : "$out/share/gtags/gtags.conf" \
       --prefix PYTHONPATH : "$(toPythonPath ${pythonPackages.pygments})"
   '';
 
