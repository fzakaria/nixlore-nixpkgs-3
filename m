From: "Leon Isenberg" <leon.isenberg@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjsHEAD: unbreak
Date: Fri, 24 Feb 2017 06:28:08 +0000
Message-ID: <23133.patch.259edc23f7f9@nixpkgs.nixlore.dev>
In-Reply-To: <23133@nixpkgs.nixlore.dev>
References: <23133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23133/commits/259edc23f7f92769b27980cb6b4c55ab3dd5a6ae
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs/base.nix | 4 +++-
 pkgs/development/compilers/ghcjs/head.nix | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghcjs/base.nix b/pkgs/development/compilers/ghcjs/base.nix
index 393278be49ef..0a25bf2f64a3 100644
--- a/pkgs/development/compilers/ghcjs/base.nix
+++ b/pkgs/development/compilers/ghcjs/base.nix
@@ -88,6 +88,8 @@
   ]
 
 , stage2 ? import ./stage2.nix
+
+, isBroken ? true
 }:
 let
   inherit (bootPkgs) ghc;
@@ -183,5 +185,5 @@ in mkDerivation (rec {
   license = stdenv.lib.licenses.bsd3;
   platforms = ghc.meta.platforms;
   maintainers = with stdenv.lib.maintainers; [ jwiegley cstrahan ];
-  broken = true;  # http://hydra.nixos.org/build/45110274
+  broken = isBroken;
 })
diff --git a/pkgs/development/compilers/ghcjs/head.nix b/pkgs/development/compilers/ghcjs/head.nix
index 1c347655ebed..281b33dffe13 100644
--- a/pkgs/development/compilers/ghcjs/head.nix
+++ b/pkgs/development/compilers/ghcjs/head.nix
@@ -47,4 +47,6 @@ bootPkgs.callPackage ./base.nix {
     "unix"
   ];
   stage2 = import ./head_stage2.nix;
+
+  isBroken = false;
 }
