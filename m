From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wrap paths for nix-serve
Date: Mon, 13 Jun 2016 20:34:02 +0000
Message-ID: <16221.patch.5671b5e500cc@nixpkgs.nixlore.dev>
In-Reply-To: <16221@nixpkgs.nixlore.dev>
References: <16221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16221/commits/5671b5e500cc242b4035a8b26cd7af4afb7d5a3c
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix-serve/default.nix  | 34 +++++++++++++++----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index 3a20fdc0fac3..defad02bf4ad 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -1,4 +1,13 @@
-{ lib, stdenv, fetchFromGitHub, perl, nix, perlPackages }:
+{
+  bzip2,
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  nix,
+  perl,
+  perlPackages,
+  stdenv,
+}:
 
 let rev = "7e09caa2a7a435aeb2cd5446aa590d6f9ae1699d"; in
 
@@ -12,12 +21,19 @@ stdenv.mkDerivation rec {
     sha256 = "0mjzsiknln3isdri9004wwjjjpak5fj8ncizyncf5jv7g4m4q1pj";
   };
 
-  buildInputs = [ perl nix ]
-    ++ (with perlPackages; [ DBI DBDSQLite Plack Starman ]);
+  buildInputs = [ makeWrapper ];
 
-  dontBuild = false;
+  propagatedBuildInputs = [
+    nix
+    perl
+    perlPackages.DBDSQLite
+    perlPackages.DBI
+    perlPackages.Plack
+    perlPackages.Starman
+  ];
+
+  phases = ["unpackPhase" "installPhase"];
 
-  # FIXME: unfortunate cut&paste.
   installPhase = ''
     mkdir -p $out/libexec/nix-serve
     cp nix-serve.psgi $out/libexec/nix-serve/nix-serve.psgi
@@ -25,10 +41,14 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cat > $out/bin/nix-serve <<EOF
     #! ${stdenv.shell}
-    PERL5LIB=$PERL5LIB exec ${perlPackages.Starman}/bin/starman $out/libexec/nix-serve/nix-serve.psgi "\$@"
+    exec ${perlPackages.Starman}/bin/starman $out/libexec/nix-serve/nix-serve.psgi "\$@"
     EOF
     chmod +x $out/bin/nix-serve
-  '';
+
+    wrapProgram $out/bin/nix-serve \
+      --prefix PATH : "${nix.out}/bin:${bzip2.out}/bin" \
+      --prefix PERL5LIB : $PERL5LIB
+    '';
 
   meta = {
     homepage = https://github.com/edolstra/nix-serve;
