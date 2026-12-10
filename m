From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] libtpms: 0.10.2-unstable-2026-05-06 -> 0.10.3-unstable-2026-12-04
Date: Thu, 10 Dec 2026 21:06:05 +0000
Message-ID: <600497.patch.75808c3de5ae@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/75808c3de5aeb82769ef1ab2250c827e91e943e6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/stefanberger/libtpms/compare/521c51073fe6f7c56023db78e56961fcaf7906e8...49284ed738df59ef25716a084d57e9d97c4a2702
(cherry picked from commit b9f0b69491f2b63f7e087393fc28f50ca2c99829)
---
 pkgs/by-name/li/libtpms/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libtpms/package.nix b/pkgs/by-name/li/libtpms/package.nix
index 5776681f505c..ecc6f9291e36 100644
--- a/pkgs/by-name/li/libtpms/package.nix
+++ b/pkgs/by-name/li/libtpms/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   pkg-config,
   autoreconfHook,
   openssl,
@@ -12,25 +11,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtpms";
-  version = "0.10.2-unstable-2026-05-06";
+  version = "0.10.3-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "stefanberger";
     repo = "libtpms";
-    rev = "521c51073fe6f7c56023db78e56961fcaf7906e8";
-    hash = "sha256-wCipOOr3LnLq1NqDtxw6hq0VTyniDwp18vBxyET/WGM=";
+    rev = "49284ed738df59ef25716a084d57e9d97c4a2702";
+    hash = "sha256-C9huz5Hj9pKnAZsqPjcSI9q0/gYYvVcg4cC6Cgkn0rg=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/stefanberger/libtpms/commit/2d9b00c4e42677cd0a9b67344f4d873ddc409a21.patch?full_index=1";
-      hash = "sha256-MVHy0sdg8ywKzu9M4ueRjH786uXQK8al21k8f+mAdR0=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
