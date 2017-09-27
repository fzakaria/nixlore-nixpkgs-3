From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] guile-lint: set version in mkDerivation
Date: Wed, 27 Sep 2017 13:53:43 +0000
Message-ID: <29850.patch.262b1cb40147@nixpkgs.nixlore.dev>
In-Reply-To: <29850@nixpkgs.nixlore.dev>
References: <29850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29850/commits/262b1cb40147a97e431c84994382a8b03741cece
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/guile/guile-lint/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/guile/guile-lint/default.nix b/pkgs/development/tools/guile/guile-lint/default.nix
index 543e30cca7b8..19441c540179 100644
--- a/pkgs/development/tools/guile/guile-lint/default.nix
+++ b/pkgs/development/tools/guile/guile-lint/default.nix
@@ -1,10 +1,8 @@
 { stdenv, fetchurl, guile }:
 
-let
+stdenv.mkDerivation rec {
   name = "guile-lint-${version}";
   version = "14";
-in stdenv.mkDerivation {
-  inherit name;
 
   src = fetchurl {
     url = "https://download.tuxfamily.org/user42/${name}.tar.bz2";
