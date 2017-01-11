From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Do not make install in cargo
Date: Wed, 11 Jan 2017 10:05:25 +0000
Message-ID: <21799.patch.b413f1379ce9@nixpkgs.nixlore.dev>
In-Reply-To: <21799@nixpkgs.nixlore.dev>
References: <21799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21799/commits/b413f1379ce90569713e1d8e63fe1562b7c15656
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo is already a cargo package, so why not build it with cargo
and safe us the special cases
---
 pkgs/development/compilers/rust/cargo.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 2b544d754d79..f0d7e0dabc27 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -23,17 +23,6 @@ rustPlatform.buildRustPackage rec {
 
   LIBGIT2_SYS_USE_PKG_CONFIG=1;
 
-  configurePhase = ''
-    ./configure --enable-optimize --prefix=$out
-  '';
-
-  buildPhase = "make";
-
-  installPhase = ''
-    make install
-    ${postInstall}
-  '';
-
   postInstall = ''
     rm "$out/lib/rustlib/components" \
        "$out/lib/rustlib/install.log" \
