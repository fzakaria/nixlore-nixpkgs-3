From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnutls: fix static build
Date: Sat, 26 Dec 2026 21:26:01 +0000
Message-ID: <607775.patch.618190490a8d@nixpkgs.nixlore.dev>
In-Reply-To: <607775@nixpkgs.nixlore.dev>
References: <607775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607775/commits/618190490a8d98745b2ca637f943bc8136b5c6c7
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.gnutls.dev` references leancrypto via propagatedBuildInputs.
`pkgsStatic.gnutls.out` references it via libgnutls.la, deleting that removes it from the runtime closure.

Fixes: 85b7dcd898b611b371f2509f22f7e90084775423.
---
 pkgs/by-name/gn/gnutls/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index fb503859d72e..252bd86b9080 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -184,7 +184,13 @@ stdenv.mkDerivation (finalAttrs: {
   # We use static linking, as it leads to smaller runtime closure in a simple way.
   # GnuTLS only pulls a small part of leancrypto functionality and only temporarily:
   # https://gitlab.com/gnutls/gnutls/-/merge_requests/1925
-  disallowedReferences = lib.optional withLeancrypto leancrypto;
+  disallowedReferences = lib.optional (withLeancrypto && !stdenv.hostPlatform.isStatic) leancrypto;
+
+  # TODO: remove static conditional on staging
+  outputChecks = lib.optionalAttrs (withLeancrypto && stdenv.hostPlatform.isStatic) {
+    out.disallowedReferences = [ leancrypto ];
+    dev.disallowedReferences = lib.optional (!stdenv.hostPlatform.isStatic) leancrypto;
+  };
 
   strictDeps = true;
 
@@ -206,6 +212,10 @@ stdenv.mkDerivation (finalAttrs: {
       # It seems only useful for static linking but basically noone does that.
       substituteInPlace "$out/lib/libgnutls.la" \
         --replace "-lunistring" ""
+    ''
+    # TODO: make unconditional on staging
+    + lib.optionalString stdenv.hostPlatform.isStatic ''
+      rm $out/lib/libgnutls.la
     '';
 
   passthru.updateScript = gitUpdater {
