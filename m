From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openssh: drop redundant inputs
Date: Mon, 28 Dec 2026 19:56:33 +0000
Message-ID: <608634.patch.368b93e86ae7@nixpkgs.nixlore.dev>
In-Reply-To: <608634@nixpkgs.nixlore.dev>
References: <608634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608634/commits/368b93e86ae7e0a50d727945b99002aaabdbd043
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/common.nix  | 5 +----
 pkgs/tools/networking/openssh/default.nix | 5 -----
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 2fe24e21d8e3..7625cbc434f1 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -4,7 +4,6 @@
   extraDesc ? "",
   src,
   extraPatches ? [ ],
-  extraNativeBuildInputs ? [ ],
   extraConfigureFlags ? [ ],
   extraMeta ? { },
 }:
@@ -15,7 +14,6 @@
   # This *is* correct, though unusual. as a way of getting krb5-config from the
   # package without splicing See: https://github.com/NixOS/nixpkgs/pull/107606
   pkgs,
-  fetchurl,
   fetchpatch,
   autoreconfHook,
   withAudit ? false,
@@ -108,8 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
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
index 5722c62bc5ba..718ddf9539d7 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -3,7 +3,6 @@
   lib,
   fetchurl,
   fetchpatch,
-  autoreconfHook,
 }:
 let
   common = opts: callPackage (import ./common.nix opts) { };
@@ -84,8 +83,6 @@ in
         })
       ];
 
-    extraNativeBuildInputs = [ autoreconfHook ];
-
     extraConfigureFlags = [ "--with-hpn" ];
     extraMeta = {
       maintainers = with lib.maintainers; [ abbe ];
@@ -111,7 +108,5 @@ in
         hash = "sha256-/gxGxXHyXo4xJXdoZiGSvKfej3Uws1vuzZUZXgZ2UwY=";
       })
     ];
-
-    extraNativeBuildInputs = [ autoreconfHook ];
   };
 }
