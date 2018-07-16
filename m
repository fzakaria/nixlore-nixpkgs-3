From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] cryptominisat: enable tests, remove unneeded xxd
Date: Mon, 16 Jul 2018 01:39:21 +0000
Message-ID: <43594.patch.1f1c86ba9ef7@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594/commits/1f1c86ba9ef7fff04dea3a081e7993716852f20d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/cryptominisat/default.nix        | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/cryptominisat/default.nix b/pkgs/applications/science/logic/cryptominisat/default.nix
index d1a42bd49b3f..092e007f140f 100644
--- a/pkgs/applications/science/logic/cryptominisat/default.nix
+++ b/pkgs/applications/science/logic/cryptominisat/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, fetchpatch, cmake, python, boost, libzip, sqlite, xxd }:
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, lit, python, boost, libzip, sqlite }:
 
 stdenv.mkDerivation rec {
   name = "cryptominisat-${version}";
@@ -12,8 +12,16 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  buildInputs = [ boost libzip sqlite python xxd ];
-  nativeBuildInputs = [ cmake ];
+  buildInputs = [ boost libzip sqlite python ];
+  nativeBuildInputs = [ cmake lit ];
+
+  cmakeFlags = [ "-DENABLE_TESTING=ON" ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    LD_LIBRARY_PATH=$PWD/lib:$LD_LIBRARY_PATH make test
+  '';
 
   meta = with stdenv.lib; {
     description = "An advanced SAT Solver";
