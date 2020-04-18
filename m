From: "Lionello Lunesu" <lio+git@lunesu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add missing deps for linux
Date: Sat, 18 Apr 2020 10:15:06 +0000
Message-ID: <85488.patch.e727346ccc54@nixpkgs.nixlore.dev>
In-Reply-To: <85488@nixpkgs.nixlore.dev>
References: <85488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85488/commits/e727346ccc54c37b8d96fb1765d688e4e4d04189
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/binary.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ldc/binary.nix b/pkgs/development/compilers/ldc/binary.nix
index 41a70662948e..56d40be86194 100644
--- a/pkgs/development/compilers/ldc/binary.nix
+++ b/pkgs/development/compilers/ldc/binary.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, curl, tzdata, autoPatchelfHook, fixDarwinDylibNames
+{ stdenv, fetchurl, curl, tzdata, autoPatchelfHook, fixDarwinDylibNames, libxml2
 , version, hashes }:
 with stdenv;
 let
@@ -18,15 +18,15 @@ in mkDerivation {
   dontBuild = true;
 
   nativeBuildInputs = [ fixDarwinDylibNames autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libxml2 stdenv.cc.cc ];
+
   propagatedBuildInputs = [ curl tzdata ];
 
   installPhase = ''
     mkdir -p $out
 
     mv bin etc import lib LICENSE README $out/
-
-    # fix paths in ldc2.conf (one level less)
-    # substituteInPlace $out/bin/ldc2.conf --replace "/../../" "/../"
   '';
 
   meta = with lib; {
