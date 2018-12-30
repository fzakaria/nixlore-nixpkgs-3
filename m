From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] iasl: fixes for cross compiling
Date: Sun, 30 Dec 2018 05:50:11 +0000
Message-ID: <53064.patch.5a3774fe4c2f@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064/commits/5a3774fe4c2fb18c3d1ae8480376edecf613bc98
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/iasl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/iasl/default.nix b/pkgs/development/compilers/iasl/default.nix
index 22f80ae559f7..25fbd0517c03 100644
--- a/pkgs/development/compilers/iasl/default.nix
+++ b/pkgs/development/compilers/iasl/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, bison, flex}:
+{stdenv, fetchurl, bison, flex, m4}:
 
 stdenv.mkDerivation rec {
   name = "iasl-${version}";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildFlags = "iasl";
 
-  buildInputs = [ bison flex ];
+  nativeBuildInputs = [ m4 bison flex ];
 
   installPhase =
     ''
