From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add explicit xprop dependency for stumpish
Date: Thu, 02 Jan 2014 17:00:56 +0000
Message-ID: <1451.patch.a4b8d648ea70@nixpkgs.nixlore.dev>
In-Reply-To: <1451@nixpkgs.nixlore.dev>
References: <1451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1451/commits/a4b8d648ea70b8bae95a1567dc18d315721f3237
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/stumpwm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/stumpwm/default.nix b/pkgs/development/lisp-modules/stumpwm/default.nix
index 58d2976d57e8..c7f987aabef0 100644
--- a/pkgs/development/lisp-modules/stumpwm/default.nix
+++ b/pkgs/development/lisp-modules/stumpwm/default.nix
@@ -8,7 +8,7 @@ buildLispPackage rec {
     rev = "565ef58f04f59e1667ec1da4087f1a43a32cd67f";
   };
   description = "Tiling window manager for X11";
-  deps = [cl-ppcre clx];
+  deps = [cl-ppcre clx pkgs.xlibs.xprop];
   buildInputs = with pkgs; [texinfo autoconf which makeWrapper];
   meta = {
     maintainers = [nixLib.maintainers.raskin];
@@ -29,6 +29,7 @@ buildLispPackage rec {
       fi;
 
       mv $out/lib/common-lisp/stumpwm/contrib/stumpish $out/bin/stumpish
+      wrapProgram "$out"/bin/stumpish --prefix PATH : "${pkgs.xlibs.xprop}/bin"
     '';
     postInstall = ''false'';
   };
