From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fmt: fix patch fetching
Date: Wed, 24 Oct 2018 06:25:55 +0000
Message-ID: <48960.patch.65e103c48213@nixpkgs.nixlore.dev>
In-Reply-To: <48960@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960/commits/65e103c48213a02c94941591671ceb4f0ffea8d6
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch is adding pkgconfig support
---
 pkgs/development/libraries/fmt/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 0b6f27bbbbba..32b965c0f816 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, enableShared ? true }:
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, enableShared ? true }:
 
 stdenv.mkDerivation rec {
   version = "5.2.1";
@@ -10,10 +10,10 @@ stdenv.mkDerivation rec {
     sha256 = "1cd8yq8va457iir1hlf17ksx11fx2hlb8i4jml8gj1875pizm0pk";
   };
   patches = [
-    pkgs.fetchpatch {
-      url = "https://github.com/fmtlib/fmt/pull/916/commits/57ae5189351665715c98b3b6ca8595b30d83033f.patch";
+    (fetchpatch {
+      url = "https://github.com/fmtlib/fmt/commit/9d0c9c4bb145a286f725cd38c90331eee7addc7f.patch";
       sha256 = "1gy93mb1s1mq746kxj4c564k2mppqp5khqdfa6im88rv29cvrl4y";
-    }
+    })
   ];
   nativeBuildInputs = [ cmake ];
   doCheck = true;
