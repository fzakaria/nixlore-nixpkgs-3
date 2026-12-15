From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] lixPackageSets.*.lix: drop isLegacyParser
Date: Tue, 15 Dec 2026 22:23:36 +0000
Message-ID: <602979.patch.c8d41e80b1c0@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/c8d41e80b1c02f1be132809cea0959ef90a4aed0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222336.lTJ2FkRW-7tRd_Pee_swqu8F23NRd8wnM8p3dkdKVew@z>

---
 pkgs/tools/package-management/lix/common-lix.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index c3fe46b0e105..69c15f09188b 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -102,7 +102,6 @@ assert lib.assertMsg (
   storeDir,
 }:
 let
-  isLegacyParser = lib.versionOlder version "2.91";
   hasDtraceSupport = lib.versionAtLeast version "2.93";
   parseToYAML = lib.versionAtLeast version "2.93";
   usesCapnp = lib.versionAtLeast version "2.94";
@@ -250,7 +249,6 @@ stdenv.mkDerivation (finalAttrs: {
     jq
     lsof
   ]
-  ++ lib.optionals isLegacyParser [ bison ]
   ++ lib.optionals enableDocumentation [
     (lib.getBin lowdown-unsandboxed)
     mdbook
@@ -280,6 +278,7 @@ stdenv.mkDerivation (finalAttrs: {
     capnproto
     editline
     openssl
+    pegtl
     sqlite
     xz
     gtest
@@ -288,7 +287,6 @@ stdenv.mkDerivation (finalAttrs: {
     rapidcheck
     toml11
   ]
-  ++ lib.optionals (!isLegacyParser) [ pegtl ]
   ++ lib.optionals (lib.versionOlder version "2.94") [ libsodium ]
   # NOTE(Raito): I'd have expected that the LLVM packaging would inject the
   # libunwind library path directly in the wrappers, but it does inject
