From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] Update default.nix
Date: Wed, 07 Dec 2016 05:21:03 +0000
Message-ID: <20964.patch.71c96333822c@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/71c96333822cfb0db61e12f079423c0bdb2bcaf3
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 9e5fadfea933..4f7723a616c1 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -35,7 +35,6 @@ in stdenv.mkDerivation rec {
   preCheck = ''
     paxmark m ./.libs/lt-pcre_jit_test
     paxmark m ./.libs/lt-pcretest
-    paxmark m ./.libs/
     '';
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
