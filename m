From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] cargo: Build optimized binary
Date: Tue, 21 Apr 2015 18:03:27 +0000
Message-ID: <7501.patch.5e8a44773903@nixpkgs.nixlore.dev>
In-Reply-To: <7501@nixpkgs.nixlore.dev>
References: <7501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7501/commits/5e8a4477390332e4315397a21a919d63af94595a
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cargo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cargo/default.nix b/pkgs/development/tools/build-managers/cargo/default.nix
index 5f21ab1235d3..dadc3a093dc7 100644
--- a/pkgs/development/tools/build-managers/cargo/default.nix
+++ b/pkgs/development/tools/build-managers/cargo/default.nix
@@ -20,7 +20,7 @@ buildRustPackage rec {
   buildInputs = [ file curl pkgconfig python openssl cmake zlib ];
 
   configurePhase = ''
-    ./configure --prefix=$out --local-cargo=${cargo}/bin/cargo
+    ./configure --enable-optimize --prefix=$out --local-cargo=${cargo}/bin/cargo
   '';
 
   buildPhase = "make";
