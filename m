From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] shaderc: Add multiple outputs
Date: Sat, 19 Jan 2019 12:36:41 +0000
Message-ID: <54314.patch.1d55e50fe4cc@nixpkgs.nixlore.dev>
In-Reply-To: <54314@nixpkgs.nixlore.dev>
References: <54314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54314/commits/1d55e50fe4cc0a70370234943c59d776c0e933b5
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/shaderc/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/shaderc/default.nix b/pkgs/development/compilers/shaderc/default.nix
index 1176d348d9d3..d56d939a0e05 100644
--- a/pkgs/development/compilers/shaderc/default.nix
+++ b/pkgs/development/compilers/shaderc/default.nix
@@ -27,6 +27,8 @@ in stdenv.mkDerivation rec {
   name = "shaderc-git-${version}";
   version = "2018-06-01";
 
+  outputs = [ "out" "lib" "bin" "dev" "static" ];
+
   src = fetchFromGitHub {
     owner = "google";
     repo = "shaderc";
@@ -41,7 +43,12 @@ in stdenv.mkDerivation rec {
   '';
 
   buildInputs = [ cmake python ];
-  enableParallelBuilding = true;
+
+  postInstall = ''
+    moveToOutput "lib/*.a" $static
+  '';
+
+  preConfigure = ''cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_BINDIR=$bin/bin"'';
 
   cmakeFlags = [ "-DSHADERC_SKIP_TESTS=ON" ];
 
