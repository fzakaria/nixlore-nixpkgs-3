From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] Update default.nix
Date: Wed, 07 Dec 2016 05:20:59 +0000
Message-ID: <20964.patch.e0a140687ad0@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/e0a140687ad0d7c8a51b36aea50bedebab78590f
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index e2adbf4a570a..71c7d85b10c9 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -33,8 +33,8 @@ in stdenv.mkDerivation rec {
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
   preCheck = ''
-    paxmark m .libs/lt-pcretest
-    paxmark m .libs/lt-pcre-jit-test
+    paxmark m $sourceDir/.libs/lt-pcretest
+    paxmark m $sourceDir/.libs/lt-pcre-jit-test
     '';
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
