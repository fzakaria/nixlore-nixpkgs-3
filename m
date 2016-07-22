From: "Josef Kemetmueller" <josef.kemetmueller@aon.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/51] openmpi: Remove libibverbs on unsupported platforms
Date: Fri, 22 Jul 2016 12:50:00 +0000
Message-ID: <17172.patch.6b149d9dc29e@nixpkgs.nixlore.dev>
In-Reply-To: <17172@nixpkgs.nixlore.dev>
References: <17172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17172/commits/6b149d9dc29e726afd62f2126d25b86b8b9a0471
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libibverbs package is only available on Linux and FreeBSD, but
openmpi can be used without it on platforms that don't support it.
---
 pkgs/development/libraries/openmpi/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index c1333ff61714..9a97eaaff090 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -26,7 +26,8 @@ in stdenv.mkDerivation rec {
   # https://www.open-mpi.org/community/lists/users/2015/11/28030.php
   patches = [ ./nbc_copy.patch ];
 
-  buildInputs = [ gfortran libibverbs ];
+  buildInputs = [ gfortran ]
+    ++ optional (stdenv.isLinux || stdenv.isFreeBSD) libibverbs;
 
   nativeBuildInputs = [ perl ];
 
@@ -46,5 +47,6 @@ in stdenv.mkDerivation rec {
     description = "Open source MPI-2 implementation";
     longDescription = "The Open MPI Project is an open source MPI-2 implementation that is developed and maintained by a consortium of academic, research, and industry partners. Open MPI is therefore able to combine the expertise, technologies, and resources from all across the High Performance Computing community in order to build the best MPI library available. Open MPI offers advantages for system and software vendors, application developers and computer science researchers.";
     maintainers = [ stdenv.lib.maintainers.mornfall ];
+    platforms = platforms.unix;
   };
 }
