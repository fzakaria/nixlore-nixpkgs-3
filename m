From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pihole-ftl: switch from mbedtls_4 to openssl
Date: Mon, 28 Dec 2026 13:21:56 +0000
Message-ID: <608476.patch.9336e0972050@nixpkgs.nixlore.dev>
In-Reply-To: <608476@nixpkgs.nixlore.dev>
References: <608476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608476/commits/9336e0972050f931ad06d77801d69c6b6758d116
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pihole-ftl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index d3b0fc79db1c..68f9fb026f4e 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -5,7 +5,7 @@
   lib,
   libidn2,
   libunistring,
-  mbedtls_4,
+  openssl,
   ncurses,
   nettle,
   nix-update-script,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
     libidn2
     libunistring
-    mbedtls_4
+    openssl
     ncurses
     nettle
     readline
