From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fixup! androidenv: use generated build tools packages with multiple versions
Date: Sun, 25 Mar 2018 22:43:01 +0000
Message-ID: <37805.patch.cb2787ef967f@nixpkgs.nixlore.dev>
In-Reply-To: <37805@nixpkgs.nixlore.dev>
References: <37805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37805/commits/cb2787ef967fff5aaed7fac7c0e2bdc1e31867a6
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index a20917ee2cc3..d595503a1f4a 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -32,7 +32,7 @@ rec {
         ncurses = pkgs.ncurses5;
     }
     else if pkgs.stdenv.system == "x86_64-darwin"
-    then import ./platforms-macosx.nix {
+    then import ./build-tools-macosx.nix {
       inherit (pkgs) stdenv fetchurl unzip zlib file;
       stdenv_32bit = pkgs_i686.stdenv;
       zlib_32bit = pkgs_i686.zlib;
