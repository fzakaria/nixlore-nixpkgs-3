From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/51] osx-private-sdk: Fix hash (#17185)
Date: Fri, 22 Jul 2016 12:49:45 +0000
Message-ID: <17172.patch.d345e1364681@nixpkgs.nixlore.dev>
In-Reply-To: <17172@nixpkgs.nixlore.dev>
References: <17172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17172/commits/d345e1364681f291c6c81e4fd3d572522aba451e
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use fetchFromGitHub
---
 pkgs/os-specific/darwin/osx-private-sdk/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/osx-private-sdk/default.nix b/pkgs/os-specific/darwin/osx-private-sdk/default.nix
index 1b8f37fdb8d1..c2c2aea54f8c 100644
--- a/pkgs/os-specific/darwin/osx-private-sdk/default.nix
+++ b/pkgs/os-specific/darwin/osx-private-sdk/default.nix
@@ -1,7 +1,8 @@
-{ stdenv, fetchgit }:
+{ stdenv, fetchFromGitHub }:
 
-fetchgit {
-  url = "https://github.com/samdmarshall/OSXPrivateSDK.git";
+fetchFromGitHub {
+  owner = "samdmarshall";
+  repo = "OSXPrivateSDK";
   rev = "f4d52b60e86b496abfaffa119a7d299562d99783";
-  sha256 = "0v1l11fqpqnzd5l2vq5c63jm1vrba56r06zpqnag87j5p1gic8lp";
+  sha256 = "0bv0884yxpvk2ishxj8gdy1w6wb0gwfq55q5qjp0s8z0z7f63zqh";
 }
