From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] partition-all-cabal-hashes: cross-compile safe
Date: Mon, 27 Nov 2017 05:40:35 +0000
Message-ID: <32096.patch.c798c7a367ab@nixpkgs.nixlore.dev>
In-Reply-To: <32096@nixpkgs.nixlore.dev>
References: <32096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32096/commits/c798c7a367abb99114ea6601c8b6ad263c7e352c
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ef3fc43a22f53cf2c00b9994569c28a83898829)
---
 pkgs/data/misc/hackage/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index eae7a814674e..14ae22798c26 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -19,7 +19,8 @@ let partition-all-cabal-hashes = stdenv.mkDerivation
       { name = "partition-all-cabal-hashes";
         src = ./partition-all-cabal-hashes.c;
         unpackPhase = "true";
-        buildInputs = [ pkgconfig libarchive glib ];
+        buildInputs = [ libarchive glib ];
+        nativeBuildInputs = [ pkgconfig ];
         buildPhase =
           "cc -O3 $(pkg-config --cflags --libs libarchive glib-2.0) $src -o partition-all-cabal-hashes";
         installPhase =
