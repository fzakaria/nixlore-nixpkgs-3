From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] coreclr: mark as not broken
Date: Fri, 06 Oct 2017 10:10:24 +0000
Message-ID: <30156.patch.856995d8cacd@nixpkgs.nixlore.dev>
In-Reply-To: <30156@nixpkgs.nixlore.dev>
References: <30156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30156/commits/856995d8cacd687f3dcf952d8f12107ca87d8155
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/coreclr/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/coreclr/default.nix b/pkgs/development/compilers/coreclr/default.nix
index ca0df6f36443..6429a51ed4dd 100644
--- a/pkgs/development/compilers/coreclr/default.nix
+++ b/pkgs/development/compilers/coreclr/default.nix
@@ -61,9 +61,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildPhase = ''
-    # set -x
     ./build.sh $BuildArch $BuildType
-    # set +x
 
     # Try to make some sensible hierarchy out of the output
     pushd bin/Product/Linux.$BuildArch.$BuildType
@@ -92,6 +90,5 @@ stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" ];
     maintainers = with stdenv.lib.maintainers; [ obadz ];
     license = stdenv.lib.licenses.mit;
-    broken = true; # CoreCLR has proven to be very difficult to package. PRs welcome if someone wants to shave that yak.
   };
 }
