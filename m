From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-serve: include bzip2 on PATH
Date: Tue, 02 Feb 2016 15:20:09 +0000
Message-ID: <12771.patch.582a7e3046b8@nixpkgs.nixlore.dev>
In-Reply-To: <12771@nixpkgs.nixlore.dev>
References: <12771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12771/commits/582a7e3046b8448686d1e70e7afbfb42e772aa4b
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-serve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index 332576a9873c..29cb3459cb60 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, perl, nix, perlPackages }:
+{ lib, stdenv, fetchFromGitHub, bzip2, perl, nix, perlPackages }:
 
 let rev = "7e09caa2a7a435aeb2cd5446aa590d6f9ae1699d"; in
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
       mkdir -p $out/bin
       cat > $out/bin/nix-serve <<EOF
       #! ${stdenv.shell}
-      PERL5LIB=$PERL5LIB exec ${perlPackages.Starman}/bin/starman $out/libexec/nix-serve/nix-serve.psgi "\$@"
+      PATH="\''${PATH}\''${PATH:+:}${bzip2.bin}/bin" PERL5LIB=$PERL5LIB exec ${perlPackages.Starman}/bin/starman $out/libexec/nix-serve/nix-serve.psgi "\$@"
       EOF
       chmod +x $out/bin/nix-serve
     '';
