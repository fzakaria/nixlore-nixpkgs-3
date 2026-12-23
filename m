From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [26.05] dawarich: add patch for CVE-2026-158232
Date: Wed, 23 Dec 2026 16:15:58 +0000
Message-ID: <606536.patch.0772bfe48c71@nixpkgs.nixlore.dev>
In-Reply-To: <606536@nixpkgs.nixlore.dev>
References: <606536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606536/commits/0772bfe48c71682d88719734f4e4c16d5c736b87
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master has newer version
---
 pkgs/by-name/da/dawarich/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 80a3b64ea110..083e8cc352cc 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -4,6 +4,7 @@
   bundlerEnv,
   fetchFromGitHub,
   fetchNpmDeps,
+  fetchpatch2,
   nixosTests,
   nodejs,
   npmHooks,
@@ -51,6 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/Freika/dawarich/security/advisories/GHSA-x483-3xv3-vp52
     # Original diff: https://github.com/Freika/dawarich/commit/46be6bab0393522183f9f18b48d9639ebc2820f4
     ./0003-GHSA-x483-3xv3-vp52.diff
+    # Fix for CVE-2026-158232
+    # https://nvd.nist.gov/vuln/detail/cve-2026-158232
+    (fetchpatch2 {
+      name = "CVE-2026-158232.patch";
+      url = "https://github.com/Freika/dawarich/commit/d9896716e324518521aa333246e6fd7df07b9c8a.patch?full_index=1";
+      hash = "sha256-2e3AHOBYTnFnJpd2uNHunp9sAodiibkBVg9LsWPcaCQ=";
+    })
   ];
 
   postPatch = ''
