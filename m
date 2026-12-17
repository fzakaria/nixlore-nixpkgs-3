From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: fix CVE-2026-146567
Date: Thu, 17 Dec 2026 14:56:13 +0000
Message-ID: <603805.patch.7c319233990a@nixpkgs.nixlore.dev>
In-Reply-To: <603805@nixpkgs.nixlore.dev>
References: <603805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603805/commits/7c319233990af5bd52f50269bdf73478d1365736
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fix to default to fully qualified user and group
names for id_provider = idp. This prevents Entra ID groups from
matching privileged local groups by name under the default settings.

Upstream: https://github.com/SSSD/sssd/pull/9804
Related: https://github.com/NixOS/nixpkgs/issues/603751
---
 pkgs/by-name/ss/sssd/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 2946772f76cf..bc90d60095cc 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   autoreconfHook,
   makeWrapper,
   adcli,
@@ -79,6 +80,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Default to fully qualified IdP names to avoid collisions with local groups.
+    (fetchpatch2 {
+      name = "CVE-2026-146567.patch";
+      url = "https://github.com/SSSD/sssd/commit/2f21b5ea17a0f56b180f15fe2891cc9b21397fc2.patch?full_index=1";
+      hash = "sha256-2VH+uKVctbAS5024UCAYafbJRtxA6L6h1+eFJfUWKWw=";
+    })
+
     # Keep in mind to check /src/external/pac_responder.m4 for Kerberos compatibility before update Kerberos !!!
     # Fix Kerberos Support version for PAC responder
     #./fix-kerberos-version.patch
