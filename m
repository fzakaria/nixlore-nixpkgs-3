From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpiboot: add riscv64-linux support
Date: Tue, 15 Dec 2026 18:10:48 +0000
Message-ID: <602890.patch.5e04ac642e79@nixpkgs.nixlore.dev>
In-Reply-To: <602890@nixpkgs.nixlore.dev>
References: <602890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602890/commits/5e04ac642e7955fdcbbc8448ef475d6607019d02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3649952363b0b83f6e85f2e45ffb0fbfe8138aab)
---
 pkgs/by-name/rp/rpiboot/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
index 6d8a7e5055a8..1dc1c03b2c0b 100644
--- a/pkgs/by-name/rp/rpiboot/package.nix
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -40,12 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
       flokli
       stv0g
     ];
-    platforms = [
-      "aarch64-linux"
-      "aarch64-darwin"
-      "armv7l-linux"
-      "armv6l-linux"
-      "x86_64-linux"
-    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
