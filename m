From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] cups: add update script
Date: Thu, 24 Dec 2026 09:42:01 +0000
Message-ID: <606832.patch.151193d5df08@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/151193d5df080c63192c12c20fd36fbc89da9668
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094201.yvtvMvAwJZM7PL7uM_v7bwsa_2nbDM4jrzFA62auI_4@z>

(cherry picked from commit 1b7c8fa0cb775233ad0316f3e50320fd34df898e)
---
 pkgs/by-name/cu/cups/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index d74ce4d0eeb7..5edd554325a1 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -22,6 +22,7 @@
   libpaper ? null,
   coreutils,
   nixosTests,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -185,6 +186,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://openprinting.github.io/cups/";
     description = "Standards-based printing system for UNIX";
