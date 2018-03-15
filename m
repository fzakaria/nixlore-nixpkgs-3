From: "Max Zerzouri" <maxdamantus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duktape: fix installation of shared libraries
Date: Thu, 15 Mar 2018 07:52:14 +0000
Message-ID: <37077.patch.f2032af769b5@nixpkgs.nixlore.dev>
In-Reply-To: <37077@nixpkgs.nixlore.dev>
References: <37077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37077/commits/f2032af769b59bdd7dae9302e7db4a452af96193
X-GitHub-Login: Maxdamantus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now using `make install` to ensure the non-versioned and major-versioned
library symlinks are created.
---
 pkgs/development/interpreters/duktape/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/duktape/default.nix b/pkgs/development/interpreters/duktape/default.nix
index c54a9d204cba..3cdc89fb3fd2 100644
--- a/pkgs/development/interpreters/duktape/default.nix
+++ b/pkgs/development/interpreters/duktape/default.nix
@@ -16,7 +16,8 @@ stdenv.mkDerivation rec {
     install -d $out/bin
     install -m755 duk $out/bin/
     install -d $out/lib
-    install -m755 libduktape* $out/lib/
+    install -d $out/include
+    make -f Makefile.sharedlibrary install INSTALL_PREFIX=$out
   '';
   enableParallelBuilding = true;
 
