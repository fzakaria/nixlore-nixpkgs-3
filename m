From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avro-c++: added support of libcxx with clang
Date: Mon, 24 Oct 2016 17:52:50 +0000
Message-ID: <19832.patch.9d0b67c9099a@nixpkgs.nixlore.dev>
In-Reply-To: <19832@nixpkgs.nixlore.dev>
References: <19832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19832/commits/9d0b67c9099ac9e1b696f08ffd92b9d48effd26f
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/avro-c++/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/avro-c++/default.nix b/pkgs/development/libraries/avro-c++/default.nix
index 1214a8c974cf..bc09f33e4879 100644
--- a/pkgs/development/libraries/avro-c++/default.nix
+++ b/pkgs/development/libraries/avro-c++/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, cmake, boost, pythonPackages
+{ stdenv, fetchurl, cmake, boost, pythonPackages, llvmPackages
+, libcxxSupport ? false
 }:
 
 let version = "1.8.1"; in
@@ -15,11 +16,14 @@ stdenv.mkDerivation {
     cmake
     boost
     pythonPackages.python
-  ];
+  ] ++ stdenv.lib.optionals libcxxSupport [ llvmPackages.clang llvmPackages.libcxx llvmPackages.libcxxabi ];
 
   preConfigure = ''
     substituteInPlace test/SchemaTests.cc --replace "BOOST_CHECKPOINT" "BOOST_TEST_CHECKPOINT"
     substituteInPlace test/buffertest.cc --replace "BOOST_MESSAGE" "BOOST_TEST_MESSAGE"
+  '' + stdenv.lib.optionalString libcxxSupport ''
+    export CXX=clang++
+    export CXXFLAGS="-nostdinc++ -I${llvmPackages.libcxx}/include/c++/v1"
   '';
 
   enableParallelBuilding = true;
