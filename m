From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] use standard idiom for 'if clause' without 'else'
Date: Wed, 14 Feb 2018 09:09:18 +0000
Message-ID: <34956.patch.976ba47be0c0@nixpkgs.nixlore.dev>
In-Reply-To: <34956@nixpkgs.nixlore.dev>
References: <34956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956/commits/976ba47be0c07a5995715cd56d513a42d0a7d2b4
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/caffe2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/caffe2/default.nix b/pkgs/development/libraries/science/math/caffe2/default.nix
index ef563bae89e8..b055acba9f15 100644
--- a/pkgs/development/libraries/science/math/caffe2/default.nix
+++ b/pkgs/development/libraries/science/math/caffe2/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
   ;
   propagatedBuildInputs = [ numpy future six python-protobuf pydot ];
 
-  patches = if stdenv.cc.isClang then [ ./update_clang_cvtsh_bugfix.patch ] else [ ];
+  patches = lib.optional stdenv.cc.isClang [ ./update_clang_cvtsh_bugfix.patch ];
 
   cmakeFlags = [ ''-DBUILD_TEST=OFF''
                  ''-DBUILD_PYTHON=ON''
