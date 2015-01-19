From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable tests for Julia 0.3.X
Date: Mon, 19 Jan 2015 16:56:51 +0000
Message-ID: <5853.patch.9dba81cd29a2@nixpkgs.nixlore.dev>
In-Reply-To: <5853@nixpkgs.nixlore.dev>
References: <5853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5853/commits/9dba81cd29a221821550bfcf23b5f2fc6f461294
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was mentioned in PR #5842 that Julia's testsuite fails under nixpkgs.

This PR enables the testsuite for Julia 0.3.X to demonstrate that it
works.

Since Julia is numerical software, I think it is a great idea to
merge this current PR so that Julia will always be tested in the
future.

I was unable to get the tests to pass on the 0.2.X branch.  However,
this branch is dead (its latest commit was Aug 8) and will receive
no more releases.
---
 pkgs/development/compilers/julia/0.3.5.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/julia/0.3.5.nix b/pkgs/development/compilers/julia/0.3.5.nix
index 36639bd0e5ee..cf33203c5e08 100644
--- a/pkgs/development/compilers/julia/0.3.5.nix
+++ b/pkgs/development/compilers/julia/0.3.5.nix
@@ -140,6 +140,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  doCheck = true;
+  checkTarget = "testall";
+
   meta = {
     description = "High-level performance-oriented dynamical language for technical computing";
     homepage = "http://julialang.org/";
