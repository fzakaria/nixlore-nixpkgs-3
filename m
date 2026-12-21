From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] bcachefs-tools: don't set installFlags
Date: Mon, 21 Dec 2026 10:48:57 +0000
Message-ID: <605431.patch.a8418e217d1c@nixpkgs.nixlore.dev>
In-Reply-To: <605431@nixpkgs.nixlore.dev>
References: <605431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605431/commits/a8418e217d1c433fd56a4618c3810f482c5a8aa2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install Makefile rule already implies install_dkms.

(cherry picked from commit eb70049ef97fdce9790b6493effbfe80393e6e22)
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index edc08c337857..3ed3cda9e5db 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -85,11 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  installFlags = [
-    "install"
-    "install_dkms"
-  ];
-
   env = {
     CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
   }
