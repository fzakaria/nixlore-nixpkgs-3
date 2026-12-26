From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] sccache: drop redundant dist-client feature
Date: Sat, 26 Dec 2026 16:24:19 +0000
Message-ID: <607692.patch.bc947e9997f0@nixpkgs.nixlore.dev>
In-Reply-To: <607692@nixpkgs.nixlore.dev>
References: <607692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607692/commits/bc947e9997f0cb67ac32abe25e03d123480b8d24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit c03ce98e19c9aa2f8aedcbb0bfd50d0dd358c8bd)
---
 pkgs/by-name/sc/sccache/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index cf2757d6c589..219934df1dc5 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -10,6 +10,7 @@
   cacert,
   versionCheckHook,
   nix-update-script,
+  # Also build the sccache-dist server; distributed client support is always built
   distributed ? false,
 }:
 
@@ -53,7 +54,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildFeatures = lib.optionals distributed [
-    "dist-client"
     "dist-server"
   ];
 
