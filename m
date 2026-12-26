From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnutls: allow references to leancrypto in static builds
Date: Sat, 26 Dec 2026 21:26:01 +0000
Message-ID: <607775.patch.2a09800ef2fe@nixpkgs.nixlore.dev>
In-Reply-To: <607775@nixpkgs.nixlore.dev>
References: <607775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607775/commits/2a09800ef2feacdaf6e79155952afc7e954e3ad9
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.gnutls` references leancrypto via propagatedBuildInputs.

Partially reverts commit 85b7dcd898b611b371f2509f22f7e90084775423.
---
 pkgs/by-name/gn/gnutls/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index fb503859d72e..6ba5216b3480 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -184,7 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
   # We use static linking, as it leads to smaller runtime closure in a simple way.
   # GnuTLS only pulls a small part of leancrypto functionality and only temporarily:
   # https://gitlab.com/gnutls/gnutls/-/merge_requests/1925
-  disallowedReferences = lib.optional withLeancrypto leancrypto;
+  disallowedReferences = lib.optional (withLeancrypto && !stdenv.hostPlatform.isStatic) leancrypto;
 
   strictDeps = true;
 
