From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] Update default.nix
Date: Wed, 07 Dec 2016 05:21:05 +0000
Message-ID: <20964.patch.bbd36d18a742@nixpkgs.nixlore.dev>
In-Reply-To: <20964@nixpkgs.nixlore.dev>
References: <20964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20964/commits/bbd36d18a74270615897ab9b5d857d686d22300f
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 76b8783a6e48..ce7fbfe86b5b 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -36,6 +36,11 @@ in stdenv.mkDerivation rec {
     paxmark m .libs/lt-pcre_jit_test
     paxmark m .libs/lt-pcretest
     paxmark m pcre_jit_test
+    paxmark m pcretest
+    paxmark m RunTest
+    paxmark m .libs/pcretest
+    paxmark m .libs/pcre_jit_test
+    paxmark m .libs/libpcre.so
     '';
   postFixup = ''
     moveToOutput bin/pcre-config "$dev"
