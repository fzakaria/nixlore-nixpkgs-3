From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] openssh: drop redundant inputs
Date: Wed, 30 Dec 2026 06:41:47 +0000
Message-ID: <609315.patch.df0b7df389b8@nixpkgs.nixlore.dev>
In-Reply-To: <609315@nixpkgs.nixlore.dev>
References: <609315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609315/commits/df0b7df389b897959af1e6d418ab8e5942edcf5e
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 7c2a551159cfa55d241cbcc23d72759ec9a3debb)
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
