From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dnscrypt-proxy: 2.1.20 -> 2.1.22
Date: Wed, 25 Nov 2026 23:34:10 +0000
Message-ID: <593341.patch.10a862a9830d@nixpkgs.nixlore.dev>
In-Reply-To: <593341@nixpkgs.nixlore.dev>
References: <593341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593341/commits/10a862a9830df93712be0b372d7c650525d911e9
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch updated to use a commit sha instead of main to prevent
the pin breaking when Arch updates the hash, see #592807.

Release:
https://github.com/DNSCrypt/dnscrypt-proxy/releases/tag/2.1.22
https://github.com/DNSCrypt/dnscrypt-proxy/releases/tag/2.1.21
---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index 4d46cb5ce1d8..1780296cc4db 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
-  buildGo127Module,
+  buildGoModule,
   fetchFromGitHub,
   fetchpatch,
   nixosTests,
 }:
 
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "dnscrypt-proxy";
-  version = "2.1.20";
+  version = "2.1.22";
 
   vendorHash = null;
 
@@ -16,13 +16,13 @@ buildGo127Module (finalAttrs: {
     owner = "DNSCrypt";
     repo = "dnscrypt-proxy";
     rev = finalAttrs.version;
-    hash = "sha256-mNOtMC5GXIE/SSPNyuEBbXQvYj4vvVAc83cQ2jeT978=";
+    hash = "sha256-3iW+DVsd4/BtahRaUsSJF9xEH6kPvxXxT6cPrwupUA4=";
   };
 
   patches = [
     (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/dnscrypt-proxy/-/raw/main/0001-Make-configuration-file-hierarchy-compliant.patch";
-      hash = "sha256-DDHDEd812ko7qYgu0zTn4toek9KZRVQEarxZIe1Mrcg=";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/dnscrypt-proxy/-/raw/0589dd15bbc273b4f3340a9d4fa723dfa4b762f6/0001-Make-configuration-file-hierarchy-compliant.patch";
+      hash = "sha256-acq1U6weRDgn5l4nfnOMWjlOBV0d80Dk07J9lQKpG0w=";
     })
   ];
 
