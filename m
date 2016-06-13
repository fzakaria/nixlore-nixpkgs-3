From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use makeBinPath function
Date: Mon, 13 Jun 2016 20:34:04 +0000
Message-ID: <16221.patch.5c7f8a1de6ae@nixpkgs.nixlore.dev>
In-Reply-To: <16221@nixpkgs.nixlore.dev>
References: <16221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16221/commits/5c7f8a1de6ae3cf28a185be2df9953b5a758fdb3
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-serve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index d3e3f762d52e..6084d517ce35 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
   };
 
   propagatedBuildInputs = [
+    bzip2
     nix
     perl
     perlPackages.DBDSQLite
@@ -38,8 +39,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cat > $out/bin/nix-serve <<EOF
     #! ${stdenv.shell}
-    export PATH=${nix.out}/bin:\$PATH
-    export PATH=${bzip2.out}/bin:\$PATH
+    export PATH=${lib.makeBinPath [nix bzip2]}:\$PATH
     export PERL5LIB=$PERL5LIB
     exec ${perlPackages.Starman}/bin/starman $out/libexec/nix-serve/nix-serve.psgi "\$@"
     EOF
