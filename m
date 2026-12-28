From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] openssh: drop redundant inputs
Date: Mon, 28 Dec 2026 23:21:34 +0000
Message-ID: <608718.patch.3d55488cbff1@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/3d55488cbff10dc5c7fd9c245048b55b0cfffc56
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232134.rUV-tF5Sb2YYxviQUcfvyz1mwQOcTG-HGj4GnB1LKMk@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/common.nix  | 4 +---
 pkgs/tools/networking/openssh/default.nix | 5 -----
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 641d8df8ee34..44ae77e18814 100644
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
@@ -114,8 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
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
