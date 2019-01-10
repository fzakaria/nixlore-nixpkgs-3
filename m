From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/64] cpp-gsl: unstable -> 2.0.0
Date: Thu, 10 Jan 2019 15:21:56 +0000
Message-ID: <53760.patch.f8b1b8aa7bb9@nixpkgs.nixlore.dev>
In-Reply-To: <53760@nixpkgs.nixlore.dev>
References: <53760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53760/commits/f8b1b8aa7bb9c111bd1a6f33f931defa8ad8bc22
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes build with gcc8
---
 pkgs/development/libraries/cpp-gsl/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/cpp-gsl/default.nix b/pkgs/development/libraries/cpp-gsl/default.nix
index 833275c72bd0..bf161475fd20 100644
--- a/pkgs/development/libraries/cpp-gsl/default.nix
+++ b/pkgs/development/libraries/cpp-gsl/default.nix
@@ -1,18 +1,21 @@
 { stdenv, fetchFromGitHub, cmake, catch }:
 
 stdenv.mkDerivation rec {
-  pname = "GSL-unstable";
-  version = "2017-02-15";
+  pname = "GSL";
+  version = "2.0.0";
   name = "${pname}-${version}";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "GSL";
-    rev = "c87c123d1b3e64ae2cf725584f0c004da4d90f1c";
-    sha256 = "0h8py468bvxnydkjs352d7a9s8hk0ihc7msjkcnzj2d7nzp5nsc1";
+    rev = "v${version}";
+    sha256 = "1kxfca9ik934nkzyn34ingkyvwpc09li81cg1yc6vqcrdw51l4ri";
   };
 
   NIX_CFLAGS_COMPILE = "-Wno-error=sign-conversion";
+  postPatch = ''
+    sed -i 's/-Wno-unknown-attributes/-Wno-error=catch-value/' tests/CMakeLists.txt
+  '';
   nativeBuildInputs = [ cmake catch ];
 
   meta = with stdenv.lib; {
