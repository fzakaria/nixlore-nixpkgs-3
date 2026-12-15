From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] lixPackageSets.*.lix: drop usesCapnp
Date: Tue, 15 Dec 2026 22:23:39 +0000
Message-ID: <602979.patch.5d1bd3a9e6fa@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/5d1bd3a9e6fa9bc0f934a456b1dc8fe9af40a6f3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222339.Wf4fnIY4n3-rM1atHJgRaK3wkeYm7X_YX3FBM5SLZXI@z>

---
 pkgs/tools/package-management/lix/common-lix.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 09a5cbd01bbc..99b9d3ff90f8 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -102,8 +102,6 @@ assert lib.assertMsg (
   storeDir,
 }:
 let
-  usesCapnp = lib.versionAtLeast version "2.94";
-
   cxxLinker = ccStdenv: lib.getExe' ccStdenv.cc "${ccStdenv.cc.targetPrefix}c++";
   hostCargoEnvVar = stdenv.hostPlatform.rust.cargoEnvVarTarget;
   buildCargoEnvVar = stdenv.buildPlatform.rust.cargoEnvVarTarget;
@@ -212,7 +210,10 @@ stdenv.mkDerivation (finalAttrs: {
     # python3.withPackages does not splice properly, see https://github.com/NixOS/nixpkgs/issues/305858
     (buildPackages.python3.withPackages (
       p:
-      [ p.python-frontmatter ]
+      [
+        p.python-frontmatter
+        p.pycapnp
+      ]
       ++ lib.optionals (lib.versionOlder version "2.94") [ p.toml ]
       ++ lib.optionals finalAttrs.doInstallCheck [
         p.aiohttp
@@ -226,7 +227,6 @@ stdenv.mkDerivation (finalAttrs: {
       ++ lib.optionals (finalAttrs.doInstallCheck && lib.versionAtLeast version "2.96") [
         p.mistletoe
       ]
-      ++ lib.optionals usesCapnp [ p.pycapnp ]
     ))
     rustPlatform.cargoSetupHook
     pkg-config
@@ -238,6 +238,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     rust-cbindgen
     cargo
+    capnproto
     # Required for libstd++ assertions that leaks inside of the final binary.
     removeReferencesTo
 
@@ -259,7 +260,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withDtrace [ systemtap-sdt ]
   ++ lib.optionals pastaFod [ passt ]
-  ++ lib.optionals usesCapnp [ capnproto ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linuxMinimal ]
   ++ lib.optionals (lib.versionAtLeast version "2.94") [ zstd ]
   ++ lib.optionals (withPlugins && finalAttrs.doInstallCheck) [
