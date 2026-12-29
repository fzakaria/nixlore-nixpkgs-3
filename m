From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_fex:_Add_patch_for_compat_with_64=E2=80=90bit_time_?= =?utf-8?q?types_on_x86-32?=
Date: Tue, 29 Dec 2026 10:51:39 +0000
Message-ID: <608875.patch.5091cddae414@nixpkgs.nixlore.dev>
In-Reply-To: <608875@nixpkgs.nixlore.dev>
References: <608875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608875/commits/5091cddae4149c1403bf10189aa346680578c18e
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fex/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index e3a0c570c427..dfde9f43769a 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -2,6 +2,7 @@
   lib,
   llvmPackages,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   pkg-config,
@@ -133,6 +134,15 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # Fix compatibility with -D_TIME_BITS=64.
+    # See: https://github.com/FEX-Emu/FEX/pull/6270
+    (fetchpatch {
+      url = "https://github.com/FEX-Emu/FEX/commit/d6e51956b4a89d79b63bd772347b02b7303034aa.patch";
+      hash = "sha256-2MHONuMZIF3zoIvpE/ui5gA3bq0ALAAFIGQAM1Ok8/I=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace FEXCore/include/git_version.h.in \
       --replace-fail "@GIT_HASH_ARRAY@" "" \
