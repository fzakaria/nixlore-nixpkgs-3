From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] noweb: use clang on darwin
Date: Thu, 10 Jan 2019 06:39:10 +0000
Message-ID: <53734.patch.3f2ba625d676@nixpkgs.nixlore.dev>
In-Reply-To: <53734@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734/commits/3f2ba625d676f96ddbfd4a83480997989e61f183
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/literate-programming/noweb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
index 333491d9a3d2..43cb6e6c2c75 100644
--- a/pkgs/development/tools/literate-programming/noweb/default.nix
+++ b/pkgs/development/tools/literate-programming/noweb/default.nix
@@ -23,6 +23,8 @@ let noweb = stdenv.mkDerivation rec {
   makeFlags = stdenv.lib.optionals (!isNull icon-lang) [
     "LIBSRC=icon"
     "ICONC=icont"
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [
+    "CC=clang"
   ];
 
   installFlags = [
