From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] libraw: add patch for CVE-2026-135167
Date: Thu, 24 Dec 2026 09:42:16 +0000
Message-ID: <606832.patch.71f4f873e3c6@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/71f4f873e3c65a064c1f50e39392101fac49c605
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094216.GpxshmwrJ0NErbnhRkH-G_wjEkmpPKUUbm2RIylRsGQ@z>

(cherry picked from commit 585dfeded17d0b615cd6a51205f2bcfb46d1d219)
---
 pkgs/by-name/li/libraw/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index f9253189c323..25fddf0342de 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   testers,
   fetchFromGitHub,
+  fetchpatch2,
   autoreconfHook,
   lcms2,
   pkg-config,
@@ -42,6 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2026-135167";
+      url = "https://github.com/LibRaw/LibRaw/commit/d270dbf557ff1f68757e1b93a84b91c3c1a13ce7.patch?full_index=1";
+      hash = "sha256-1bkUNgeZzDVMHEzX/R5Cg4EDpG2+5MkZpZLFUh9VO5A=";
+    })
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
     substituteInPlace libraw*.pc.in --replace-fail -lstdc++ ""
   '';
