From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add *all* stumpish dependencies
Date: Thu, 02 Jan 2014 17:00:57 +0000
Message-ID: <1451.patch.0ce5dedefa33@nixpkgs.nixlore.dev>
In-Reply-To: <1451@nixpkgs.nixlore.dev>
References: <1451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1451/commits/0ce5dedefa33861595d7e8d181b16c197beebda0
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, remove xprop from deps again, this is used for
propagatedBuildInputs only.
---
 pkgs/development/lisp-modules/stumpwm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/stumpwm/default.nix b/pkgs/development/lisp-modules/stumpwm/default.nix
index c7f987aabef0..b72c0b737443 100644
--- a/pkgs/development/lisp-modules/stumpwm/default.nix
+++ b/pkgs/development/lisp-modules/stumpwm/default.nix
@@ -8,7 +8,7 @@ buildLispPackage rec {
     rev = "565ef58f04f59e1667ec1da4087f1a43a32cd67f";
   };
   description = "Tiling window manager for X11";
-  deps = [cl-ppcre clx pkgs.xlibs.xprop];
+  deps = [cl-ppcre clx];
   buildInputs = with pkgs; [texinfo autoconf which makeWrapper];
   meta = {
     maintainers = [nixLib.maintainers.raskin];
@@ -29,7 +29,7 @@ buildLispPackage rec {
       fi;
 
       mv $out/lib/common-lisp/stumpwm/contrib/stumpish $out/bin/stumpish
-      wrapProgram "$out"/bin/stumpish --prefix PATH : "${pkgs.xlibs.xprop}/bin"
+      wrapProgram "$out"/bin/stumpish --prefix PATH : "${pkgs.xlibs.xprop}/bin:${pkgs.coreutils}/bin:${pkgs.gnugrep}/bin:${pkgs.gnused}/bin:${pkgs.rlwrap}/bin"
     '';
     postInstall = ''false'';
   };
