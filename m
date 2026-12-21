From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] vault-bin: modernize
Date: Mon, 21 Dec 2026 07:47:48 +0000
Message-ID: <605373.patch.4ade46dba942@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/4ade46dba9427a70211e04fa37e45d150ef490ea
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/va/vault-bin/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vault-bin/package.nix b/pkgs/by-name/va/vault-bin/package.nix
index bc489d62a810..2bf26b429284 100644
--- a/pkgs/by-name/va/vault-bin/package.nix
+++ b/pkgs/by-name/va/vault-bin/package.nix
@@ -4,10 +4,13 @@
   fetchzip,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vault-bin";
   version = "2.2.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -26,7 +29,7 @@ stdenv.mkDerivation rec {
       };
     in
     fetchzip {
-      url = "https://releases.hashicorp.com/vault/${version}/vault_${version}_${suffix}.zip";
+      url = "https://releases.hashicorp.com/vault/${finalAttrs.version}/vault_${finalAttrs.version}_${suffix}.zip";
       stripRoot = false;
       inherit hash;
     };
@@ -72,4 +75,4 @@ stdenv.mkDerivation rec {
       "aarch64-linux"
     ];
   };
-}
+})
