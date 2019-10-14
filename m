From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ispc: set doCheck to false.
Date: Mon, 14 Oct 2019 18:19:43 +0000
Message-ID: <71134.patch.fb9c902876e5@nixpkgs.nixlore.dev>
In-Reply-To: <71134@nixpkgs.nixlore.dev>
References: <71134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71134/commits/fb9c902876e569ffc612498e6c717e2052b3ee78
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ispc/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
index 762d1233bb6e..8b126681f027 100644
--- a/pkgs/development/compilers/ispc/default.nix
+++ b/pkgs/development/compilers/ispc/default.nix
@@ -20,7 +20,12 @@ stdenv.mkDerivation rec {
   # there are missing dependencies in the Makefile, causing sporadic build failures
   enableParallelBuilding = false;
 
-  doCheck = true;
+  # The ispc test suite is brittle because it compares results to
+  # results computed with C.  This is sensitive to things like
+  # non-associative floating point summation, using the x87 FPU, and
+  # vagaries of the system math library (functions like sqrt are
+  # apparently not guaranteed by IEEE to be bit-exact).
+  doCheck = false;
 
   buildInputs = with llvmPackages; [
     which
