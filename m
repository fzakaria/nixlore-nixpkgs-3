From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Update default.nix
Date: Wed, 07 Dec 2016 05:21:01 +0000
Message-ID: <20964.patch.a9d9fd67ea8d@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/a9d9fd67ea8def7b38320399d2912b842ae30698
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 42d1f00109f0..b4ba7509cb00 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
   preCheck = ''
-    paxmark m $sourceDir/.libs/lt-pcre_jit_test
+    paxmark m pcre_jit_test
     '';
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
