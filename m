From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] prevent gmp from keeping a reference to darwin's bootstrap-tools
Date: Tue, 03 Mar 2015 22:08:59 +0000
Message-ID: <6653.patch.2c7620aa5a78@nixpkgs.nixlore.dev>
In-Reply-To: <6653@nixpkgs.nixlore.dev>
References: <6653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6653/commits/2c7620aa5a78a388b76eba6e6d91b60fb93a0f33
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/5.1.x.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gmp/5.1.x.nix b/pkgs/development/libraries/gmp/5.1.x.nix
index 0df1a4f8cd83..4ad96e03d27a 100644
--- a/pkgs/development/libraries/gmp/5.1.x.nix
+++ b/pkgs/development/libraries/gmp/5.1.x.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, m4, cxx ? true, withStatic ? true }:
 
-with { inherit (stdenv.lib) optional; };
+with { inherit (stdenv.lib) optional optionals; };
 
 stdenv.mkDerivation rec {
   name = "gmp-5.1.3";
@@ -24,7 +24,10 @@ stdenv.mkDerivation rec {
     ++ (if cxx then [ "--enable-cxx"  ]
                else [ "--disable-cxx" ])
     ++ optional (cxx && stdenv.isDarwin) "CPPFLAGS=-fexceptions"
-    ++ optional stdenv.isDarwin "ABI=64"
+    # CC=cc works regardless of gcc or clang, and this prevents the generated
+    # output from retaining unnecessary absolute references to our bootstrap
+    # tools during the darwin stdenv bootstrapping
+    ++ optionals stdenv.isDarwin ["CC=cc" "ABI=64"]
     ++ optional stdenv.is64bit "--with-pic"
     ;
 
