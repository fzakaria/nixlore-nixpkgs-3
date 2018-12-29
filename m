From: "John Q Crosscompiler" <john.q.crosscompiler@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-4.8: fixup cross compilation after merging #15867
Date: Sat, 29 Dec 2018 08:21:24 +0000
Message-ID: <53028.patch.e2279f8b143a@nixpkgs.nixlore.dev>
In-Reply-To: <53028@nixpkgs.nixlore.dev>
References: <53028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53028/commits/e2279f8b143a476c83f3359d8a6b9174d7a53fff
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken from https://pastebin.com/my8gcybx given to me on IRC.
---
 pkgs/development/compilers/gcc/4.8/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
index 60db368c403a..922dc9d4f129 100644
--- a/pkgs/development/compilers/gcc/4.8/default.nix
+++ b/pkgs/development/compilers/gcc/4.8/default.nix
@@ -362,7 +362,7 @@ stdenv.mkDerivation ({
   EXTRA_TARGET_FLAGS = optionals
     (targetPlatform != hostPlatform && libcCross != null)
     ([
-      "-idirafter ${libcCross.dev}/include"
+      "-idirafter ${getDev libcCross}/include"
     ] ++ optionals (! crossStageStatic) [
       "-B${libcCross.out}/lib"
     ]);
