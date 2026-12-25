From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskell.compiler.ghc9103DebianBinary: fix powerpc64-linux build
Date: Fri, 25 Dec 2026 14:23:55 +0000
Message-ID: <607234.patch.861029e2db21@nixpkgs.nixlore.dev>
In-Reply-To: <607234@nixpkgs.nixlore.dev>
References: <607234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607234/commits/861029e2db21c1a1f85464cabe0672f4ca3e7eee
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/development/compilers/ghc/9.10.3-debian-binary.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix b/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
index 2ce28d3a6638..69dcac14eb15 100644
--- a/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
+++ b/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
@@ -272,11 +272,11 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace $out/lib/ghc/lib/settings \
         --replace-fail ${debUsed.toolPrefix}gcc gcc \
         --replace-fail ${debUsed.toolPrefix}g++ g++ \
-        --replace-fail ${debUsed.toolPrefix}ld ld \
+        --replace-fail /usr/bin/${debUsed.toolPrefix}ld ld \
         --replace-fail ${debUsed.toolPrefix}ar ar \
         --replace-fail ${debUsed.toolPrefix}ranlib ranlib \
-        --replace-fail llc-18 llc \
-        --replace-fail opt-18 opt
+        --replace-fail llc-21 llc \
+        --replace-fail opt-21 opt
     '';
 
   # On Linux, use patchelf to modify the executables so that they can
