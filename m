From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "mono5: fixup build by using older gnumake"
Date: Sat, 02 Jan 2027 13:11:17 +0000
Message-ID: <610545.patch.49518ff9cc4b@nixpkgs.nixlore.dev>
In-Reply-To: <610545@nixpkgs.nixlore.dev>
References: <610545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610545/commits/49518ff9cc4b88315144ac2e655117a352ef5f8f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bb9f138f00f4b77218e50ecf905074c238c2b4f2.
An overly old hack of mine.  We don't even have mono5 anymore,
and gnumake42 is so old now that it will be more trouble than worth:
https://hydra.nixos.org/build/358211225
---
 pkgs/development/compilers/mono/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/mono/generic.nix b/pkgs/development/compilers/mono/generic.nix
index 5b01d37dee17..730b051c6895 100644
--- a/pkgs/development/compilers/mono/generic.nix
+++ b/pkgs/development/compilers/mono/generic.nix
@@ -20,7 +20,6 @@
   automake,
   cmake,
   which,
-  gnumake42,
   enableParallelBuilding ? true,
   extraPatches ? [ ],
   env ? { },
@@ -41,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3
     which
-    gnumake42
     gettext
   ];
   buildInputs = [
