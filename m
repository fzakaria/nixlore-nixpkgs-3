From: "Mitch Tishmack" <mitch.tishmack@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pbzip2 embeds g++ for compilation in Makefile
Date: Sun, 22 Nov 2015 20:15:13 +0000
Message-ID: <11212.patch.2724ea07dd63@nixpkgs.nixlore.dev>
In-Reply-To: <11212@nixpkgs.nixlore.dev>
References: <11212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11212/commits/2724ea07dd639ba469f14cadb7ff5ab5f7d6f38e
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On non gnu systems replace g++ with c++ in the Makefile.
---
 pkgs/tools/compression/pbzip2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/pbzip2/default.nix b/pkgs/tools/compression/pbzip2/default.nix
index ff03b9b30c51..dae57866148f 100644
--- a/pkgs/tools/compression/pbzip2/default.nix
+++ b/pkgs/tools/compression/pbzip2/default.nix
@@ -12,6 +12,9 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ bzip2 ];
+
+  preBuild = if !stdenv.cc.isGNU then ''substituteInPlace Makefile --replace g++ c++'' else '''';
+
   installPhase = ''
       make install PREFIX=$out
   '';
@@ -21,6 +24,6 @@ stdenv.mkDerivation rec {
     description = "A parallel implementation of bzip2 for multi-core machines";
     license = licenses.bsd2;
     maintainers = with maintainers; [viric];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
