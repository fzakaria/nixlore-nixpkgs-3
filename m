From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] set paths explicitly instead of makeWrapper
Date: Mon, 13 Jun 2016 20:34:03 +0000
Message-ID: <16221.patch.b2d5d3f5026f@nixpkgs.nixlore.dev>
In-Reply-To: <16221@nixpkgs.nixlore.dev>
References: <16221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16221/commits/b2d5d3f5026fd383fde0f2636aee172a783d822d
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-serve/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index defad02bf4ad..d3e3f762d52e 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -2,7 +2,6 @@
   bzip2,
   fetchFromGitHub,
   lib,
-  makeWrapper,
   nix,
   perl,
   perlPackages,
@@ -21,8 +20,6 @@ stdenv.mkDerivation rec {
     sha256 = "0mjzsiknln3isdri9004wwjjjpak5fj8ncizyncf5jv7g4m4q1pj";
   };
 
-  buildInputs = [ makeWrapper ];
-
   propagatedBuildInputs = [
     nix
     perl
@@ -41,14 +38,13 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cat > $out/bin/nix-serve <<EOF
     #! ${stdenv.shell}
+    export PATH=${nix.out}/bin:\$PATH
+    export PATH=${bzip2.out}/bin:\$PATH
+    export PERL5LIB=$PERL5LIB
     exec ${perlPackages.Starman}/bin/starman $out/libexec/nix-serve/nix-serve.psgi "\$@"
     EOF
     chmod +x $out/bin/nix-serve
-
-    wrapProgram $out/bin/nix-serve \
-      --prefix PATH : "${nix.out}/bin:${bzip2.out}/bin" \
-      --prefix PERL5LIB : $PERL5LIB
-    '';
+  '';
 
   meta = {
     homepage = https://github.com/edolstra/nix-serve;
