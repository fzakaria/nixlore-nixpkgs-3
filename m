From: "Robert Vollmert" <rob@vllmrt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-modules/protobuf: fix darwin build by passing C++ includes explicitly
Date: Mon, 19 Jun 2017 11:29:24 +0000
Message-ID: <26709.patch.9ea503fa5576@nixpkgs.nixlore.dev>
In-Reply-To: <26709@nixpkgs.nixlore.dev>
References: <26709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26709/commits/9ea503fa55763f52b5a750fd440e270fb41326c1
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #26531.

Copies the matplotlib solution, as mentioned by @knedlsepp.
---
 pkgs/development/python-modules/protobuf.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/protobuf.nix b/pkgs/development/python-modules/protobuf.nix
index f2f0f5025d11..44b9ed70a185 100644
--- a/pkgs/development/python-modules/protobuf.nix
+++ b/pkgs/development/python-modules/protobuf.nix
@@ -1,5 +1,5 @@
 { stdenv, python, buildPythonPackage
-, protobuf, google_apputils, pyext
+, protobuf, google_apputils, pyext, libcxx
 , disabled, doCheck ? true }:
 
 with stdenv.lib;
@@ -8,6 +8,9 @@ buildPythonPackage rec {
   inherit (protobuf) name src;
   inherit disabled doCheck;
 
+  # work around python distutils compiling C++ with $CC
+  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
+
   propagatedBuildInputs = [ protobuf google_apputils ];
   buildInputs = [ google_apputils pyext ];
 
