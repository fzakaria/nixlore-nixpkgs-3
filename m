From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fix reported bug on #fc094db
Date: Fri, 16 Feb 2018 14:07:55 +0000
Message-ID: <35039.patch.f6bdea9c732d@nixpkgs.nixlore.dev>
In-Reply-To: <35039@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039/commits/f6bdea9c732d06b19fee2824fea5bb48f427a1a9
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/z88dk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/z88dk/default.nix b/pkgs/development/compilers/z88dk/default.nix
index 47fb2f3a32da..4e3c7bfcee73 100644
--- a/pkgs/development/compilers/z88dk/default.nix
+++ b/pkgs/development/compilers/z88dk/default.nix
@@ -3,15 +3,15 @@
 stdenv.mkDerivation rec {
 
   repo = "z88dk";
-  version = "unstable-2018-02-20";
-  rev = "da4648333983e4b6755a343ba917a7e4af23de7c";
+  version = "unstable-2018-02-21";
+  rev = "57623766828abb0a9a75b7b6f0ffe3191dbf390c";
   short_rev = "${builtins.substring 0 7 rev}";
   name = "${repo}-${version}";
 
   src = fetchFromGitHub {
     inherit rev repo;
     owner = "z88dk";
-    sha256 = "1iq9m9sjbsmwb39fdzii8lwjk3d8zq92jhh8dd7nmcdggqg81sy9";
+    sha256 = "0q64k5rjk32asny8aw9afjsr2dc975m9bks2l6vsslsv2saxsf1v";
   };
 
   meta = with stdenv.lib; {
