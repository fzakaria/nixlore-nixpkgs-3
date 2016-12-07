From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] Update default.nix
Date: Wed, 07 Dec 2016 05:20:55 +0000
Message-ID: <20964.patch.068528091bdc@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/068528091bdc9cb7fc38f3e5c70ed92241618b45
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 3d9e4316de44..97d5f6bcb22b 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -32,7 +32,7 @@ in stdenv.mkDerivation rec {
   doCheck = with stdenv; !(isCygwin || isFreeBSD);
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
-  postBuild = stdenv.lib.optional doCheck "paxmark m $out/.libs/lt-pcre-jit-test";
+  postBuild = stdenv.lib.optional doCheck "paxmark m .libs/lt-pcre-jit-test";
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
   ''
