From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] Update default.nix
Date: Wed, 07 Dec 2016 05:21:07 +0000
Message-ID: <20964.patch.743a1abad8ce@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/743a1abad8cefe9108b3ffa9c0995248cb178268
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index b945e263a2d5..2c7bd81b9131 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -33,14 +33,14 @@ in stdenv.mkDerivation rec {
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
   preCheck = ''
-    #paxmark m $sourceDir/.libs/lt-pcre_jit_test
+    # paxmark m $sourceDir/.libs/lt-pcre_jit_test
     paxmark m $sourceDir/.libs/lt-pcretest
-    /*paxmark m pcre_jit_test
-    paxmark m pcretest
-    paxmark m RunTest
-    paxmark m .libs/pcretest
-    paxmark m .libs/pcre_jit_test
-    paxmark m .libs/libpcre.so*/
+    #paxmark m pcre_jit_test
+    #paxmark m pcretest
+    #paxmark m RunTest
+    #paxmark m .libs/pcretest
+    #paxmark m .libs/pcre_jit_test
+    #paxmark m .libs/libpcre.so
     '';
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
