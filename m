From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.cypari: don't use pkgsStatic.gmp
Date: Sat, 24 Oct 2026 20:03:23 +0000
Message-ID: <578481.patch.c8ca5a50bcd8@nixpkgs.nixlore.dev>
In-Reply-To: <578481@nixpkgs.nixlore.dev>
References: <578481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578481/commits/c8ca5a50bcd8b4c989e3c83be1fcc1a91db257a3
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avoids musl-targeting builds of libgmp, libgmpxx
---
 pkgs/development/python-modules/cypari/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
index 04eaeade3a74..7076a4aa0b04 100644
--- a/pkgs/development/python-modules/cypari/default.nix
+++ b/pkgs/development/python-modules/cypari/default.nix
@@ -12,8 +12,8 @@
   perl,
 
   # static libraries
-  pkgsStatic,
-  gmpStatic ? pkgsStatic.gmp,
+  gmp,
+  gmpStatic ? gmp.override { withStatic = true; },
   pari,
   pariStatic_2_15 ? pari.overrideAttrs (
     finalAttrs: oldAttrs: {
