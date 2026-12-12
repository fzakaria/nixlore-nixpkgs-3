From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] gnutls: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:52 +0000
Message-ID: <601400.patch.40c8cc6b597b@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/40c8cc6b597b58233c0bfae1b0bc0141efa7dc68
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151952.jECTNwboA3KDwQGJvTHqgYcJaAop8GbcXT6c-7a1Wt4@z>

Nettle 4 gets found by configure and satisfies the dependency requirements.
`ldd $out/lib/libgnutls.so` confirms `nettle_4` is linked into gnutls.
---
 pkgs/by-name/gn/gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index df21d5943035..263751d022f6 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   zlib,
   libtasn1,
-  nettle,
+  nettle_4,
   pkg-config,
   perl,
   gmp,
@@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
   ];
 
-  propagatedBuildInputs = [ nettle ];
+  propagatedBuildInputs = [ nettle_4 ];
 
   strictDeps = true;
 
