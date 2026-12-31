From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] gnutls: unconditionalize static fixes
Date: Thu, 31 Dec 2026 11:25:51 +0000
Message-ID: <609787.patch.c0482f5b4aac@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/c0482f5b4aacec99db8762ce2bb21265d00261e1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112551.c3fNMh3yM4I0_EMCOYz87nwBIoEjiclv4JiFiy31AUc@z>

See fb1f6e38247c397bedb3a494df5bbd4ad4f455b2
---
 pkgs/by-name/gn/gnutls/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index 252bd86b9080..7be4c91d7fcf 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -184,13 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
   # We use static linking, as it leads to smaller runtime closure in a simple way.
   # GnuTLS only pulls a small part of leancrypto functionality and only temporarily:
   # https://gitlab.com/gnutls/gnutls/-/merge_requests/1925
-  disallowedReferences = lib.optional (withLeancrypto && !stdenv.hostPlatform.isStatic) leancrypto;
-
-  # TODO: remove static conditional on staging
-  outputChecks = lib.optionalAttrs (withLeancrypto && stdenv.hostPlatform.isStatic) {
-    out.disallowedReferences = [ leancrypto ];
-    dev.disallowedReferences = lib.optional (!stdenv.hostPlatform.isStatic) leancrypto;
-  };
+  outputChecks.out.disallowedReferences = lib.optional withLeancrypto leancrypto;
 
   strictDeps = true;
 
@@ -199,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Also empty files won't work, and we want to avoid potentially impure /etc/
   preCheck = "NIX_SSL_CERT_FILE=${./dummy.crt}";
 
-  # Fixup broken libtool and pkg-config files
+  # Fixup broken pkg-config files
   preFixup =
     lib.optionalString (!isDarwin) ''
       sed ${lib.optionalString tpmSupport "-e 's,-ltspi,-L${trousers}/lib -ltspi,'"} \
@@ -208,13 +202,8 @@ stdenv.mkDerivation (finalAttrs: {
           -e 's,-lgmp,-L${gmp.out}/lib -lgmp,' \
           -i $out/lib/*.la "$dev/lib/pkgconfig/gnutls.pc"
     ''
+    # libgnutls.la would reference leancrypto in static builds
     + ''
-      # It seems only useful for static linking but basically noone does that.
-      substituteInPlace "$out/lib/libgnutls.la" \
-        --replace "-lunistring" ""
-    ''
-    # TODO: make unconditional on staging
-    + lib.optionalString stdenv.hostPlatform.isStatic ''
       rm $out/lib/libgnutls.la
     '';
 
