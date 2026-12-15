From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] lixPackageSets.*.lix: drop parseToYAML
Date: Tue, 15 Dec 2026 22:23:38 +0000
Message-ID: <602979.patch.5130a61a5d3e@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/5130a61a5d3e3e05604071fe6443495ca2b47057
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222338.eWHDUuj_2sBM2fXI14zPnCT4k7vFSEsMwDYYvaldA8A@z>

---
 pkgs/tools/package-management/lix/common-lix.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 4c2f0b082096..09a5cbd01bbc 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -102,7 +102,6 @@ assert lib.assertMsg (
   storeDir,
 }:
 let
-  parseToYAML = lib.versionAtLeast version "2.93";
   usesCapnp = lib.versionAtLeast version "2.94";
 
   cxxLinker = ccStdenv: lib.getExe' ccStdenv.cc "${ccStdenv.cc.targetPrefix}c++";
@@ -246,6 +245,7 @@ stdenv.mkDerivation (finalAttrs: {
     git
     mercurial
     jq
+    yq
     lsof
   ]
   ++ lib.optionals enableDocumentation [
@@ -259,7 +259,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withDtrace [ systemtap-sdt ]
   ++ lib.optionals pastaFod [ passt ]
-  ++ lib.optionals parseToYAML [ yq ]
   ++ lib.optionals usesCapnp [ capnproto ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linuxMinimal ]
   ++ lib.optionals (lib.versionAtLeast version "2.94") [ zstd ]
