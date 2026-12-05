From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] sequoia-wot: 0.15.0-unstable-2026-02-25 -> 0.15.4
Date: Sat, 05 Dec 2026 22:12:42 +0000
Message-ID: <598119.patch.0f31cabb0ed9@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/0f31cabb0ed9cb9b043b7dc148a5c059778deeae
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index 6004090a9915..5784c8f724b4 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitLab,
   fetchpatch,
+  aws-lc,
   installShellFiles,
   pkg-config,
   nettle_3,
@@ -13,16 +14,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sequoia-wot";
-  version = "0.15.0-unstable-2026-02-25";
+  version = "0.15.4";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-wot";
-    rev = "47a8fe9fe42319cae7a1185a2370e2e07f7e2898";
-    hash = "sha256-yL5Rod35M+wWfK3Ido+EPtyRKsOqEYmUW7v17oF6iZs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-14OcJHxpNDhd4EPYL2vLShc7FDNTQAihH4VCNP5z32g=";
   };
 
-  cargoHash = "sha256-ykQbFoMH9+HILSlqhPuuW0xaNnUpXiSbhzQfNo66IKc=";
+  cargoHash = "sha256-P9NEJlZ4VfiBZ3e/B64tKkcy/94SaPyr8Cg3Hf9Gz0w=";
 
   patches = [
     # Update expired test data
@@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     sqlite
   ]
