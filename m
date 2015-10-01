From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: shared libs must be enabled for new ghcs
Date: Thu, 01 Oct 2015 19:35:27 +0000
Message-ID: <10170.patch.d1e0c5e25022@nixpkgs.nixlore.dev>
In-Reply-To: <10170@nixpkgs.nixlore.dev>
References: <10170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10170/commits/d1e0c5e25022cf17e37c6db153490ca4b6c2e541
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 8e2a61806022..aeec40f226b6 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -49,6 +49,12 @@
 
 assert editedCabalFile != null -> revision != null;
 
+# GHC >= 7.8 uses the platform's dynamic loader for loading packages
+# at runtime (used for interactive code evaluation, like done by GHCi
+# or TemplateHaskell), which requires that we build shared libraries
+# as well.
+assert (!(ghc.isGhcjs or false) && stdenv.lib.versionOlder "7.7" ghc.version) -> enableSharedLibraries;
+
 let
 
   inherit (stdenv.lib) optional optionals optionalString versionOlder
