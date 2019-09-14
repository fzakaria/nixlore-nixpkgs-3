From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fscrypt-experimental: 2.4 -> 2.5
Date: Sat, 14 Sep 2019 02:53:29 +0000
Message-ID: <68740.patch.cc392373e964@nixpkgs.nixlore.dev>
In-Reply-To: <68740@nixpkgs.nixlore.dev>
References: <68740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68740/commits/cc392373e96478eabcd34a64b7c52525f32e8686
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/fscrypt/releases/tag/v0.2.5
---
 pkgs/os-specific/linux/fscrypt/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/fscrypt/default.nix b/pkgs/os-specific/linux/fscrypt/default.nix
index cdd42e98f06b..57f88b5cc8e0 100644
--- a/pkgs/os-specific/linux/fscrypt/default.nix
+++ b/pkgs/os-specific/linux/fscrypt/default.nix
@@ -1,22 +1,22 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, pam }:
+{ stdenv, buildGoModule, fetchFromGitHub, pam }:
 
 # Don't use this for anything important yet!
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "fscrypt";
-  version = "unstable-2019-08-29";
-
-  goPackagePath = "github.com/google/fscrypt";
+  version = "0.2.5";
 
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "fscrypt";
-    rev = "8a3acda2011e9a080ee792c1e11646e6118a4930";
-    sha256 = "17h6r5lqiz0cw9vsixv48a1p78nd7bs1kncg6p4lfagl7kr5hpls";
+    rev = "v${version}";
+    sha256 = "1jf6363kc9id3ar93znlcglx3llgv01ccp3nlbamm98rm9dps4qk";
   };
 
+  modSha256 = "0x6jq895cc2jvxjzvc4dpx2c1ml6ggm7gmdd1wgab6q0wzqasfcq";
+
   buildInputs = [ pam ];
 
   meta = with stdenv.lib; {
