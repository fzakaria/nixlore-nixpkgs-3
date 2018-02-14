From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] use fetchFromGitHub instead of fetchurl
Date: Wed, 14 Feb 2018 09:09:15 +0000
Message-ID: <34956.patch.b8630a7f43cd@nixpkgs.nixlore.dev>
In-Reply-To: <34956@nixpkgs.nixlore.dev>
References: <34956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956/commits/b8630a7f43cd24dd4aa828231ac83fe112af6740
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/caffe2/default.nix         | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/science/math/caffe2/default.nix b/pkgs/development/libraries/science/math/caffe2/default.nix
index 8d5ec09dac57..1afa070f59a5 100644
--- a/pkgs/development/libraries/science/math/caffe2/default.nix
+++ b/pkgs/development/libraries/science/math/caffe2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, config, fetchurl, fetchFromGitHub
+{ stdenv, lib, config, fetchFromGitHub
 , cmake
 , glog, google-gflags, gtest
 , protobuf, snappy
@@ -61,10 +61,11 @@ in
 stdenv.mkDerivation rec {
   name = "caffe2-${version}";
   version = "0.8.1";
-  src = fetchurl {
-    name = "caffe2-0.8.1.tar.gz";
-    url = "https://github.com/caffe2/caffe2/archive/v0.8.1.tar.gz";
-    sha256 = "1a798nlh69hjw55grl4nwk5n7j5df63yhlfyzninsqmg9i8khy9b";
+  src = fetchFromGitHub {
+    owner = "caffe2";
+    repo = "caffe2";
+    rev = "v${version}";
+    sha256 = "18y7zjc69j6n5642l9caddl641b0djf3pjn4wacdsc1wk1jiyqk8";
   };
 
   nativeBuildInputs = [ cmake doxygen gtest ];
