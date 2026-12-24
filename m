From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] microfetch: 1.2.0 -> 1.2.3
Date: Thu, 24 Dec 2026 09:42:10 +0000
Message-ID: <606832.patch.ccd86d930ee3@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/ccd86d930ee31c5bfaea98d31448ac883e4d0b34
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094210.TcMjX-vAVw-AMxvosqbD-HmFwVh2s-ntlbL6qVH3EpQ@z>

(cherry picked from commit 09c8bdf76f660fb6b15a74cbf447332b7cd6026a)
---
 pkgs/by-name/mi/microfetch/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
index 6ce77db31bfe..7516afccc0e3 100644
--- a/pkgs/by-name/mi/microfetch/package.nix
+++ b/pkgs/by-name/mi/microfetch/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "microfetch";
-  version = "1.2.0";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "NotAShelf";
     repo = "microfetch";
-    tag = "${finalAttrs.version}";
-    hash = "sha256-Hi9U1WqCCoXnZx8ZgT5+fT2grTdNPC73fTAn0l9kzkg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6HinqqKWiZaM5MHVYn2ifFMfgUgWL2/7FF6bMaedLbo=";
   };
 
-  cargoHash = "sha256-7tN5E95uEJBUT1OMAnjkXnbSZjO23KWi8Vc3Cic9nek=";
+  cargoHash = "sha256-kJ8W9CBrVKPOhbefpYXnSyb9OVAAFY16WAwFhzp5J2A=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ mold ];
 
