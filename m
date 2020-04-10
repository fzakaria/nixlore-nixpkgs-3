From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: do a release build (without -g)
Date: Fri, 10 Apr 2020 00:35:58 +0000
Message-ID: <84867.patch.18bce0e52bd7@nixpkgs.nixlore.dev>
In-Reply-To: <84867@nixpkgs.nixlore.dev>
References: <84867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84867/commits/18bce0e52bd79e01d1d8d456140fd7fc7bf8da0b
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes parts of the compiler from the closure.
---
 pkgs/development/libraries/protobuf/generic-v3.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
index 01f74bc48eb7..59e7ad709978 100644
--- a/pkgs/development/libraries/protobuf/generic-v3.nix
+++ b/pkgs/development/libraries/protobuf/generic-v3.nix
@@ -35,6 +35,10 @@ mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation {
   buildInputs = [ zlib ];
   configureFlags = if buildProtobuf == null then [] else [ "--with-protoc=${buildProtobuf}/bin/protoc" ];
 
+  # Enable a release build without "-g"
+  # see https://github.com/protocolbuffers/protobuf/issues/6941
+  CXXFLAGS="-O2 -std=c++11 -DNDEBUG";
+
   enableParallelBuilding = true;
 
   doCheck = true;
