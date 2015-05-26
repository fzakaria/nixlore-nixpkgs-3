From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/41] rebase fixes
Date: Tue, 26 May 2015 10:35:32 +0000
Message-ID: <8003.patch.a67ce3a2297b@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/a67ce3a2297bcf06323b20b9cf9cc3011ea7776e
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/2.7/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index 69f9226f723b..e2e35244fbb3 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -1,4 +1,3 @@
-<<<<<<< HEAD
 { stdenv, fetchurl, self, callPackage
 , bzip2, openssl, expat, libffi
 
@@ -78,6 +77,7 @@ let
         ] ++ optionals x11Support [ tcl tk x11 libX11 ]
     )
     ++ optional zlibSupport zlib;
+    #[ expat libffi ]
 
   # Build the basic Python interpreter without modules that have
   # external dependencies.
