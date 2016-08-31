From: "Adrien Devresse" <adrien.devresse@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmpi: fix libtool issue #18147 by stripping libtool *.la files
Date: Wed, 31 Aug 2016 10:06:40 +0000
Message-ID: <18148.patch.2a79d296d3de@nixpkgs.nixlore.dev>
In-Reply-To: <18148@nixpkgs.nixlore.dev>
References: <18148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18148/commits/2a79d296d3de74da77b49ca8dc9d356b1a7a1c8d
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openmpi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 9a97eaaff090..c7ab69e5169d 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -42,6 +42,10 @@ in stdenv.mkDerivation rec {
     patchShebangs ompi/mpi/fortran/base/gen-mpi-sizeof.pl
   '';
 
+  postInstall = ''
+		rm -f $out/lib/*.la
+   '';
+
   meta = {
     homepage = http://www.open-mpi.org/;
     description = "Open source MPI-2 implementation";
