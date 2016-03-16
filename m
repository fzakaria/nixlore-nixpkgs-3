From: "Bruno Bzeznik Bruno.Bzeznik@imag.fr" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmpi: added infiniband support (ibverbs)
Date: Wed, 16 Mar 2016 17:48:17 +0000
Message-ID: <13967.patch.2f36475cff35@nixpkgs.nixlore.dev>
In-Reply-To: <13967@nixpkgs.nixlore.dev>
References: <13967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13967/commits/2f36475cff358af54709b6fcbd96744568b43712
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openmpi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 1862e633ad50..18dc2251013e 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, gfortran, perl
+{stdenv, fetchurl, gfortran, perl, libibverbs
 
 # Enable the Sun Grid Engine bindings
 , enableSGE ? false
@@ -20,7 +20,7 @@ in stdenv.mkDerivation rec {
     sha256 = "14p4px9a3qzjc22lnl6braxrcrmd9rgmy7fh4qpanawn2pgfq6br";
   };
 
-  buildInputs = [ gfortran ];
+  buildInputs = [ gfortran libibverbs ];
 
   nativeBuildInputs = [ perl ];
 
