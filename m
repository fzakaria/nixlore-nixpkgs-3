From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] eggDerivation: Move postInstall into installPhase.
Date: Mon, 27 Oct 2014 11:52:51 +0000
Message-ID: <4682.patch.8d5fe133bd54@nixpkgs.nixlore.dev>
In-Reply-To: <4682@nixpkgs.nixlore.dev>
References: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682/commits/8d5fe133bd546bab8cb929ff10df30d9b4f44197
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/eggDerivation.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/chicken/eggDerivation.nix b/pkgs/development/compilers/chicken/eggDerivation.nix
index 6ccacb668322..97ce9d9be79b 100644
--- a/pkgs/development/compilers/chicken/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/eggDerivation.nix
@@ -32,10 +32,6 @@ stdenv.mkDerivation ({
 
     chicken-install -p $out ${stdenv.lib.concatStringsSep " " chickenInstallFlags}
 
-    runHook postInstall
-  '';
-
-  postInstall = ''
     for f in $out/bin/*
     do
       wrapProgram $f \
@@ -44,5 +40,7 @@ stdenv.mkDerivation ({
         --prefix CHICKEN_INCLUDE_PATH \; \"$CHICKEN_INCLUDE_PATH\;$out/share/\" \
         --prefix PATH : "$out/bin:${chicken}/bin:$CHICKEN_REPOSITORY_EXTRA:$CHICKEN_REPOSITORY"
     done
+
+    runHook postInstall
   '';
 } // (builtins.removeAttrs args ["name" "buildInputs"]) // override)
