From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.libktorrent: switch from libgcrypt to openssl
Date: Fri, 18 Dec 2026 12:48:24 +0000
Message-ID: <604198.patch.426a000dc153@nixpkgs.nixlore.dev>
In-Reply-To: <604198@nixpkgs.nixlore.dev>
References: <604198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604198/commits/426a000dc15346d799cf91b7406e3259f647ef2e
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/libktorrent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/gear/libktorrent/default.nix b/pkgs/kde/gear/libktorrent/default.nix
index c802f01111f9..2ddc18e42cac 100644
--- a/pkgs/kde/gear/libktorrent/default.nix
+++ b/pkgs/kde/gear/libktorrent/default.nix
@@ -4,7 +4,7 @@
   qt5compat,
   boost,
   gmp,
-  libgcrypt,
+  openssl,
 }:
 mkKdeDerivation {
   pname = "libktorrent";
@@ -14,6 +14,6 @@ mkKdeDerivation {
   extraPropagatedBuildInputs = [
     boost
     gmp
-    libgcrypt
+    openssl
   ];
 }
