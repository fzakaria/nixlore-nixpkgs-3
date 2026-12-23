From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tnef: 1.4.18 -> 1.5.0
Date: Wed, 23 Dec 2026 19:12:49 +0000
Message-ID: <606581.patch.c3081e4996db@nixpkgs.nixlore.dev>
In-Reply-To: <606581@nixpkgs.nixlore.dev>
References: <606581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606581/commits/c3081e4996db90796ddfbaa0b4a1e75eb025de71
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/tn/tnef/package.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/tn/tnef/package.nix b/pkgs/by-name/tn/tnef/package.nix
index 36746531a6f8..23d32a49e2a9 100644
--- a/pkgs/by-name/tn/tnef/package.nix
+++ b/pkgs/by-name/tn/tnef/package.nix
@@ -2,30 +2,20 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.4.18";
+  version = "1.5.0";
   pname = "tnef";
 
   src = fetchFromGitHub {
     owner = "verdammelt";
     repo = "tnef";
-    rev = finalAttrs.version;
-    sha256 = "104g48mcm00bgiyzas2vf86331w7bnw7h3bc11ib4lp7rz6zqfck";
+    tag = finalAttrs.version;
+    hash = "sha256-VqFBzokavpdMgeTDTybuPs2V1fLuALq5iaIf4+W2CIQ=";
   };
 
-  patches = [
-    # Fix gcc-15 build failure: https://github.com/verdammelt/tnef/pull/49
-    (fetchpatch {
-      name = "gcc-15.patch";
-      url = "https://github.com/verdammelt/tnef/commit/86bfa75cfacbe71c8d5282fa0065981b4544c5ad.patch";
-      hash = "sha256-iWQop57riqwDLVi5Ba5s4f34lGXgvKO3ZMTgWbAoRIY=";
-    })
-  ];
-
   doCheck = true;
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -40,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
       The TNEF program allows one to unpack the attachments which were encapsulated into the TNEF attachment. Thus alleviating the need to use Microsoft Outlook to view the attachment.
     '';
     homepage = "https://github.com/verdammelt/tnef";
+    changelog = "https://github.com/verdammelt/tnef/blob/${finalAttrs.src.tag}/NEWS";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ peterhoeg ];
     platforms = lib.platforms.all;
