From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] Update default.nix
Date: Wed, 07 Dec 2016 05:21:06 +0000
Message-ID: <20964.patch.034c547bd68c@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/034c547bd68ceef56fc2ad12def41bf75a150399
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index ce7fbfe86b5b..b945e263a2d5 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -33,14 +33,14 @@ in stdenv.mkDerivation rec {
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
   preCheck = ''
-    paxmark m .libs/lt-pcre_jit_test
-    paxmark m .libs/lt-pcretest
-    paxmark m pcre_jit_test
+    #paxmark m $sourceDir/.libs/lt-pcre_jit_test
+    paxmark m $sourceDir/.libs/lt-pcretest
+    /*paxmark m pcre_jit_test
     paxmark m pcretest
     paxmark m RunTest
     paxmark m .libs/pcretest
     paxmark m .libs/pcre_jit_test
-    paxmark m .libs/libpcre.so
+    paxmark m .libs/libpcre.so*/
     '';
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
