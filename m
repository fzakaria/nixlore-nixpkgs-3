From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] Update default.nix
Date: Wed, 07 Dec 2016 05:21:00 +0000
Message-ID: <20964.patch.09dbf259d880@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/09dbf259d88066af168ca7cddd7814c8ac2e770d
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 71c7d85b10c9..42d1f00109f0 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -33,8 +33,7 @@ in stdenv.mkDerivation rec {
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
   preCheck = ''
-    paxmark m $sourceDir/.libs/lt-pcretest
-    paxmark m $sourceDir/.libs/lt-pcre-jit-test
+    paxmark m $sourceDir/.libs/lt-pcre_jit_test
     '';
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
