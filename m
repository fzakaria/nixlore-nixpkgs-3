From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] Update default.nix
Date: Wed, 07 Dec 2016 05:21:04 +0000
Message-ID: <20964.patch.24c078b35b1a@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/24c078b35b1ac0b57180b1f33f2265c90751d450
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 4f7723a616c1..76b8783a6e48 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -33,8 +33,9 @@ in stdenv.mkDerivation rec {
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
   preCheck = ''
-    paxmark m ./.libs/lt-pcre_jit_test
-    paxmark m ./.libs/lt-pcretest
+    paxmark m .libs/lt-pcre_jit_test
+    paxmark m .libs/lt-pcretest
+    paxmark m pcre_jit_test
     '';
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
