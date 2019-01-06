From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpython: Un-remove some test data
Date: Sun, 06 Jan 2019 05:15:02 +0000
Message-ID: <53479.patch.b3e457ec885e@nixpkgs.nixlore.dev>
In-Reply-To: <53479@nixpkgs.nixlore.dev>
References: <53479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53479/commits/b3e457ec885e17112dc2ec9d9f14e422d32dd913
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These certificates are used in asyncio's tests in a way that doesn't
affect CPython directly, but does affect some dependencies, in
particular txaio.

Fixes NixOS/nixpkgs#53474.
---
 pkgs/development/interpreters/python/cpython/3.5/default.nix | 1 +
 pkgs/development/interpreters/python/cpython/3.6/default.nix | 1 +
 pkgs/development/interpreters/python/cpython/3.7/default.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
index 92c277aacd4f..de90306a885a 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.5/default.nix
@@ -133,6 +133,7 @@ in stdenv.mkDerivation {
     for item in $out/lib/python${majorVersion}/test/*; do
       if [[ "$item" != */test_support.py*
          && "$item" != */test/support
+         && "$item" != */test/*.pem
          && "$item" != */test/libregrtest
          && "$item" != */test/regrtest.py* ]]; then
         rm -rf "$item"
diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
index cad35cac53a8..10ba88e02f82 100644
--- a/pkgs/development/interpreters/python/cpython/3.6/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.6/default.nix
@@ -148,6 +148,7 @@ in stdenv.mkDerivation {
     for item in $out/lib/python${majorVersion}/test/*; do
       if [[ "$item" != */test_support.py*
          && "$item" != */test/support
+         && "$item" != */test/*.pem
          && "$item" != */test/libregrtest
          && "$item" != */test/regrtest.py* ]]; then
         rm -rf "$item"
diff --git a/pkgs/development/interpreters/python/cpython/3.7/default.nix b/pkgs/development/interpreters/python/cpython/3.7/default.nix
index a008be707c2c..02f9a91df2fb 100644
--- a/pkgs/development/interpreters/python/cpython/3.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.7/default.nix
@@ -115,6 +115,7 @@ in stdenv.mkDerivation {
     for item in $out/lib/python${majorVersion}/test/*; do
       if [[ "$item" != */test_support.py*
          && "$item" != */test/support
+         && "$item" != */test/*.pem
          && "$item" != */test/libregrtest
          && "$item" != */test/regrtest.py* ]]; then
         rm -rf "$item"
