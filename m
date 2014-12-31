From: "Raffael Mancini" <raffael@mancini.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ipopt: Added an environment variable that enables building using the new GCC
Date: Wed, 31 Dec 2014 17:34:40 +0000
Message-ID: <5519.patch.ef2cdca0b5a6@nixpkgs.nixlore.dev>
In-Reply-To: <5519@nixpkgs.nixlore.dev>
References: <5519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5519/commits/ef2cdca0b5a6523511e8ab528f0d3e8fd99fe9da
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script only checks for a specific version to enable a fix in
finding cstdlib and cstring.
---
 pkgs/development/libraries/science/math/ipopt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/science/math/ipopt/default.nix b/pkgs/development/libraries/science/math/ipopt/default.nix
index 3a22ecb73fca..6b82024409a2 100644
--- a/pkgs/development/libraries/science/math/ipopt/default.nix
+++ b/pkgs/development/libraries/science/math/ipopt/default.nix
@@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
     sha256 = "0sji4spl5dhw1s3f9y0ym09gi7d1c8wldn6wbiap4q8dq7cvklq5";
   };
 
+  preConfigure = ''
+     export CXXDEFS="-DHAVE_RAND -DHAVE_CSTRING -DHAVE_CSTDIO"
+  '';
+
   nativeBuildInputs = [ unzip ];
 
   buildInputs = [ gfortran blas liblapack ];
