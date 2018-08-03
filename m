From: "Sophia Donataccio" <srdqty@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mlton: refactor and adds mlton20180207Binary mlton20180207 mltonHEAD
Date: Fri, 03 Aug 2018 01:59:12 +0000
Message-ID: <44386.patch.bb7ed2cd8119@nixpkgs.nixlore.dev>
In-Reply-To: <44386@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386/commits/bb7ed2cd8119583a8ed2f5ef0b8b71f26bd436ce
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds mltonHEAD.

Summary of all the changes in this branch:

* mlton20130715
  - for this one I just copy and pasted the old default.nix
  - I have tested some projects that compile with this version and don't
    compile with the newer version, so I think it makes sense to keep
    the old version

* mlton20180207Binary
  - This is used to build the source derivations

* mlton20180207
  - latest release

* mltonHEAD
  - latest commit to the master branch of the github repo at the time of
    creating this derivation
---
 pkgs/development/compilers/mlton/default.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix              | 5 +++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
index b32a817e20ac..aaf588851402 100644
--- a/pkgs/development/compilers/mlton/default.nix
+++ b/pkgs/development/compilers/mlton/default.nix
@@ -15,4 +15,12 @@ rec {
     sha256 = "00rdd2di5x1dzac64il9z05m3fdzicjd3226wwjyynv631jj3q2a";
     inherit stdenv fetchgit gmp;
   };
+
+  mltonHEAD = import ./from-git-source.nix {
+    mltonBootstrap = mlton20180207Binary;
+    version = "HEAD";
+    rev = "e149c9917cfbfe6aba5c986a958ed76d5cc6cfde";
+    sha256 = "0a0j1i0f0fxw2my1309srq5j3vz0kawrrln01gxms2m5hy5dl50d";
+    inherit stdenv fetchgit gmp;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a221c194a246..011a42c32552 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7165,9 +7165,10 @@ with pkgs;
   inherit (callPackage ../development/compilers/mlton {})
     mlton20130715
     mlton20180207Binary
-    mlton20180207;
+    mlton20180207
+    mltonHEAD;
 
-  mlton = mlton20130715;
+  mlton = mlton20180207;
 
   mono  = mono5;
   mono5 = mono58;
