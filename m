From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] checkpolicy: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 03:41:35 +0000
Message-ID: <606769.patch.f273bfe94b9a@nixpkgs.nixlore.dev>
In-Reply-To: <606769@nixpkgs.nixlore.dev>
References: <606769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606769/commits/f273bfe94b9a0e9073bebbc58c494d9d83dbd071
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 298350728078610e2088899f85c3e22920270d75)
---
 pkgs/by-name/ch/checkpolicy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/checkpolicy/package.nix b/pkgs/by-name/ch/checkpolicy/package.nix
index 9422f0807d29..6bb04be8bc54 100644
--- a/pkgs/by-name/ch/checkpolicy/package.nix
+++ b/pkgs/by-name/ch/checkpolicy/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "checkpolicy";
-  version = "3.11";
+  version = "3.12.1";
   inherit (libsepol) se_url;
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/checkpolicy-${finalAttrs.version}.tar.gz";
-    hash = "sha256-m4G/zu9/qdAvmHLlanhvND3FjvS1cT3ODVxBbluEzvo=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/checkpolicy-${finalAttrs.version}.tar.gz";
+    hash = "sha256-X1dn9DHn+XsMG11mFR4TIlTOjGKQbBO9woSyK5FaxV0=";
   };
 
   nativeBuildInputs = [
