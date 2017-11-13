From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: fixup bootstrap tools
Date: Mon, 13 Nov 2017 00:29:44 +0000
Message-ID: <31577.patch.bb13a74d7528@nixpkgs.nixlore.dev>
In-Reply-To: <31577@nixpkgs.nixlore.dev>
References: <31577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31577/commits/bb13a74d75286784d57d8c16452e9417053fe74e
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello.src is now an IPFS? thing so we need to use .srcTarball for the test.

should fix stdenvBootstrapTools.x86_64-darwin.test that is currently blocking nixpkgs-unstable:

https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents
---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 65f0cba51f72..3f076f87a1fb 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -321,7 +321,7 @@ in rec {
       $CXX -v -o $out/bin/bar bar.cc
       $out/bin/bar
 
-      tar xvf ${hello.src}
+      tar xvf ${hello.srcTarball}
       cd hello-*
       ./configure --prefix=$out
       make
