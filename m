From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnutls: fix static build
Date: Sat, 26 Dec 2026 21:26:01 +0000
Message-ID: <607775.patch.d6522ad529ce@nixpkgs.nixlore.dev>
In-Reply-To: <607775@nixpkgs.nixlore.dev>
References: <607775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607775/commits/d6522ad529ce1a0b4321cbb88eddabe5e931c15a
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.gnutls` references leancrypto via propagatedBuildInputs.
Delete libgnutls.la to remove it from the runtime closure.

Fixes: 85b7dcd898b611b371f2509f22f7e90084775423.
---
 pkgs/by-name/gn/gnutls/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index fb503859d72e..eeb7ca1955d3 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -184,7 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
   # We use static linking, as it leads to smaller runtime closure in a simple way.
   # GnuTLS only pulls a small part of leancrypto functionality and only temporarily:
   # https://gitlab.com/gnutls/gnutls/-/merge_requests/1925
-  disallowedReferences = lib.optional withLeancrypto leancrypto;
+  disallowedReferences = lib.optional (withLeancrypto && !stdenv.hostPlatform.isStatic) leancrypto;
 
   strictDeps = true;
 
@@ -206,6 +206,10 @@ stdenv.mkDerivation (finalAttrs: {
       # It seems only useful for static linking but basically noone does that.
       substituteInPlace "$out/lib/libgnutls.la" \
         --replace "-lunistring" ""
+    ''
+    # TODO: make unconditional on staging
+    + lib.optionalString stdenv.hostPlatform.isStatic ''
+      rm $out/lib/libgnutls.la
     '';
 
   passthru.updateScript = gitUpdater {
