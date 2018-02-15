From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add bsd to supported platforms
Date: Thu, 15 Feb 2018 09:14:37 +0000
Message-ID: <34998.patch.a48ec98abcd8@nixpkgs.nixlore.dev>
In-Reply-To: <34998@nixpkgs.nixlore.dev>
References: <34998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34998/commits/a48ec98abcd8dcb83d963fa490479e3c5aea68e3
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cpp-gsl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/cpp-gsl/default.nix b/pkgs/development/libraries/cpp-gsl/default.nix
index 1a24b54c0f14..ecd86354ee82 100644
--- a/pkgs/development/libraries/cpp-gsl/default.nix
+++ b/pkgs/development/libraries/cpp-gsl/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
      use by the C++ Core Guidelines maintained by the Standard C++ Foundation.
      This package contains Microsoft's implementation of GSL.
     '';
-    platforms = with stdenv.lib.platforms; linux ++ darwin;
+    platforms = stdenv.lib.platforms.unix;
     license = licenses.mit;
     maintainers = with maintainers; [ yuriaisaka ];
   };
