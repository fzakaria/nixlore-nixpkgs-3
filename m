From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] openssh: drop redundant inputs
Date: Thu, 31 Dec 2026 11:25:55 +0000
Message-ID: <609787.patch.7c2a551159cf@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/7c2a551159cfa55d241cbcc23d72759ec9a3debb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112555.uW0ox067qzkLBOI4vxPuTJuztYxGDgztR97vDocFgUg@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/common.nix  | 4 +---
 pkgs/tools/networking/openssh/default.nix | 5 -----
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 6eb97973deed..7a03ef558477 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -4,7 +4,6 @@
   hash,
   extraDesc ? "",
   extraPatches ? [ ],
-  extraNativeBuildInputs ? [ ],
   extraConfigureFlags ? [ ],
   extraMeta ? { },
 }:
@@ -108,8 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
   # This is not the same as the krb5 from the inputs! pkgs.krb5 is
   # needed here to access krb5-config in order to cross compile. See:
   # https://github.com/NixOS/nixpkgs/pull/107606
-  ++ lib.optional withKerberos pkgs.krb5
-  ++ extraNativeBuildInputs;
+  ++ lib.optional withKerberos pkgs.krb5;
   buildInputs = [
     zlib
     libedit
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 737ba4c24967..bafdfd6617da 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -2,7 +2,6 @@
   callPackage,
   lib,
   fetchpatch,
-  autoreconfHook,
 }:
 let
   common = opts: callPackage (import ./common.nix opts) { };
@@ -72,8 +71,6 @@ in
         })
       ];
 
-    extraNativeBuildInputs = [ autoreconfHook ];
-
     extraConfigureFlags = [ "--with-hpn" ];
     extraMeta = {
       maintainers = with lib.maintainers; [ abbe ];
@@ -95,7 +92,5 @@ in
         hash = "sha256-/gxGxXHyXo4xJXdoZiGSvKfej3Uws1vuzZUZXgZ2UwY=";
       })
     ];
-
-    extraNativeBuildInputs = [ autoreconfHook ];
   };
 }
