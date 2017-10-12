From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] easyloggingpp: 9.95.0 -> 9.96.0
Date: Thu, 12 Oct 2017 00:58:23 +0000
Message-ID: <30337.patch.d12c93b62d7c@nixpkgs.nixlore.dev>
In-Reply-To: <30337@nixpkgs.nixlore.dev>
References: <30337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30337/commits/d12c93b62d7c4a0271412406b0064f28d68da228
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/easyloggingpp/default.nix            | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/easyloggingpp/default.nix b/pkgs/development/libraries/easyloggingpp/default.nix
index e8b4abd68b3e..80c3f7b100e1 100644
--- a/pkgs/development/libraries/easyloggingpp/default.nix
+++ b/pkgs/development/libraries/easyloggingpp/default.nix
@@ -4,13 +4,14 @@
 { stdenv, fetchFromGitHub, cmake, gtest }:
 stdenv.mkDerivation rec {
   name = "easyloggingpp-${version}";
-  version = "9.95.0";
+  version = "9.96.0";
   src = fetchFromGitHub {
     owner = "muflihun";
     repo = "easyloggingpp";
     rev = "v${version}";
-    sha256 = "0gzmznw6ffag9x55lixxffy6x7mvb7691x0md4q9rbh88zkws7kq";
+    sha256 = "134arh13rksfsxa80h6xw104458ihzp1mpblz5sprx5gxkq7yqfv";
   };
+
   nativeBuildInputs = [cmake];
   buildInputs = [gtest];
   cmakeFlags = [ "-Dtest=ON" ];
@@ -19,15 +20,6 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -p $out/include
     cp ../src/easylogging++.cc $out/include
-    mkdir -p $out/lib/pkgconfig
-    cat << EOF > $out/lib/pkgconfig/easyloggingpp.pc
-    Name: easyloggingpp
-    Description: A C++ Logging Library
-    Version: ${version}
-    prefix=$out
-    includedir=\''${prefix}/include
-    Cflags: -I\''${includedir}
-    EOF
   '';
   meta = {
     description = "C++ logging library";
