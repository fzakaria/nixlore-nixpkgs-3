From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] Correctly set windows doubles
Date: Wed, 17 Oct 2018 03:01:09 +0000
Message-ID: <48602.patch.c8040003f0a0@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602/commits/c8040003f0a0bf2ac79adc3646669a3e718d4ec8
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mingw is the toolchain name but it is actually run on a window kernel
---
 lib/systems/doubles.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 3d45935bc076..fddd5c85574a 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -16,7 +16,7 @@ let
     "x86_64-cygwin" "x86_64-darwin" "x86_64-freebsd" "x86_64-linux"
     "x86_64-netbsd" "x86_64-openbsd" "x86_64-solaris"
 
-    "x86_64-mingw32" "i686-mingw32"
+    "x86_64-windows" "i686-windows"
   ];
 
   allParsed = map parse.mkSystemFromString all;
