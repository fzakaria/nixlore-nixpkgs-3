From: "Svend Sorensen" <svend@ciffer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg: Add comment about when to drop fix-gpgsm-linking.patch
Date: Wed, 10 Aug 2016 18:33:23 +0000
Message-ID: <17642.patch.ac2836610d86@nixpkgs.nixlore.dev>
In-Reply-To: <17642@nixpkgs.nixlore.dev>
References: <17642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17642/commits/ac2836610d864e9ccbe6247baddcd74d4f11094f
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/21.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/gnupg/21.nix b/pkgs/tools/security/gnupg/21.nix
index b5f1f3b94b79..7913b22976b7 100644
--- a/pkgs/tools/security/gnupg/21.nix
+++ b/pkgs/tools/security/gnupg/21.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
     readline libusb gnutls adns openldap zlib bzip2
   ];
 
+  # gpgsm-linking is fixed by commit (c49c43d7) in the gnupg master branch;
+  # fix-gpgsm-linking.patch should be dropped after gnupg 2.1.15 is released
   patches = [ ./fix-gpgsm-linking.patch ];
 
   postPatch = stdenv.lib.optionalString stdenv.isLinux ''
