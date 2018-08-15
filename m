From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tor: use OpenSSL 1.1.0
Date: Wed, 15 Aug 2018 19:49:22 +0000
Message-ID: <45082.patch.2af3d8b964ae@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082/commits/2af3d8b964ae5d99a987074fe35a909ca009fb32
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works around an issue introduced with the OpenSSL 1.0.2p bump.
The test tortls/cert_matches_key is using `EVP_PKEY_asn1_new` in a now
unsupported way.

From the changelog of OpenSSL 1.0.2p:
  *) Make EVP_PKEY_asn1_new() a bit stricter about its input.  A NULL pem_str
     parameter is no longer accepted, as it leads to a corrupt table.  NULL
     pem_str is reserved for alias entries only.

Using the 1.1.0 releases seesm to be fine.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a97e14270ca9..03d3f7361326 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5059,7 +5059,7 @@ with pkgs;
 
   tokei = callPackage ../development/tools/misc/tokei { };
 
-  tor = callPackage ../tools/security/tor { };
+  tor = callPackage ../tools/security/tor { openssl = openssl_1_1_0; };
 
   tor-arm = callPackage ../tools/security/tor/tor-arm.nix { };
 
