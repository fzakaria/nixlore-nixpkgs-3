From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] Update default.nix
Date: Wed, 07 Dec 2016 05:20:58 +0000
Message-ID: <20964.patch.1b654a5aee2a@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/1b654a5aee2a1ef44a62a7c40a2afd60ad48003f
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 9f18762ff16e..e2adbf4a570a 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -32,7 +32,10 @@ in stdenv.mkDerivation rec {
   doCheck = with stdenv; !(isCygwin || isFreeBSD);
     # XXX: test failure on Cygwin
     # we are running out of stack on both freeBSDs on Hydra
-  preCheck = "paxmark m $sourceRoot/.libs/lt-pcre-jit-test";
+  preCheck = ''
+    paxmark m .libs/lt-pcretest
+    paxmark m .libs/lt-pcre-jit-test
+    '';
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
   ''
