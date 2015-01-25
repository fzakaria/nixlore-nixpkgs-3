From: "Moritz Kiefer" <moritz.kiefer@purelyfunctional.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fix openjdk8 build for i686
Date: Sun, 25 Jan 2015 22:16:31 +0000
Message-ID: <5965.patch.ea3013094394@nixpkgs.nixlore.dev>
In-Reply-To: <5965@nixpkgs.nixlore.dev>
References: <5965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5965/commits/ea30130943944c7ceeef56faf5e445b69d940e86
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see http://mail.openjdk.java.net/pipermail/core-libs-dev/2013-July/019203.html
---
 pkgs/development/compilers/openjdk/openjdk8.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk/openjdk8.nix b/pkgs/development/compilers/openjdk/openjdk8.nix
index 98bf5bbad2c5..58cec16165b1 100644
--- a/pkgs/development/compilers/openjdk/openjdk8.nix
+++ b/pkgs/development/compilers/openjdk/openjdk8.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation {
     "--with-build-number=b${build}"
     "--with-milestone=fcs"
   ];
-  buildFlags = "all";
+  buildFlags = "DEBUG_BINARIES=true all";
   installPhase = ''
     mkdir -p $out/lib/openjdk $out/share $jre/lib/openjdk
 
