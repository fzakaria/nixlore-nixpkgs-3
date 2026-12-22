From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnum4: drop obsolete Cygwin patch
Date: Tue, 22 Dec 2026 00:11:27 +0000
Message-ID: <605777.patch.9a336061050b@nixpkgs.nixlore.dev>
In-Reply-To: <605777@nixpkgs.nixlore.dev>
References: <605777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605777/commits/9a336061050ba2e905f02095ba21ad2cee84b380
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222001127.HEesLVYR9pVqj3ee5xlpbvZo0nvS8nppU5CVZpu9L9k@z>

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/gn/gnum4/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnum4/package.nix b/pkgs/by-name/gn/gnum4/package.nix
index 899e5b9885fe..8a9ac87f8f40 100644
--- a/pkgs/by-name/gn/gnum4/package.nix
+++ b/pkgs/by-name/gn/gnum4/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  gnulib,
   texinfo,
 }:
 
@@ -20,8 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3Eh+EdLwyeAVVbsa8mvk6umD7I8HJnRlBbQycYbrIfw=";
   };
 
-  patches = lib.optional stdenv.hostPlatform.isCygwin gnulib.patches.memcpy-fix-backport-250512;
-
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
   # necessary for FreeBSD code path in configure
   postPatch = ''
