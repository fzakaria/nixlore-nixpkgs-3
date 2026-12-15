From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] lixPackageSets.*.lix: drop hasDtraceSupport
Date: Tue, 15 Dec 2026 22:23:37 +0000
Message-ID: <602979.patch.8e79520c2c6c@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/8e79520c2c6c0b919a49c91ddf2ae87ae6cbcbf1
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222337.ideprLoh6ZAn0XAiS3gn9KYhDJTGuTQifPPCWPnysto@z>

---
 pkgs/tools/package-management/lix/common-lix.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 69c15f09188b..4c2f0b082096 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -102,7 +102,6 @@ assert lib.assertMsg (
   storeDir,
 }:
 let
-  hasDtraceSupport = lib.versionAtLeast version "2.93";
   parseToYAML = lib.versionAtLeast version "2.93";
   usesCapnp = lib.versionAtLeast version "2.94";
 
@@ -258,7 +257,7 @@ stdenv.mkDerivation (finalAttrs: {
     mdbook-linkcheck2
     cacert
   ]
-  ++ lib.optionals (hasDtraceSupport && withDtrace) [ systemtap-sdt ]
+  ++ lib.optionals withDtrace [ systemtap-sdt ]
   ++ lib.optionals pastaFod [ passt ]
   ++ lib.optionals parseToYAML [ yq ]
   ++ lib.optionals usesCapnp [ capnproto ]
@@ -295,7 +294,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isx86_64) [ libcpuid ]
   ++ lib.optionals withLibseccomp [ libseccomp ]
   ++ lib.optionals withAWS [ aws-sdk-cpp ]
-  ++ lib.optionals (hasDtraceSupport && withDtrace) [ libsystemtap ]
+  ++ lib.optionals withDtrace [ libsystemtap ]
   ++ lib.optionals useMimalloc [ mimalloc ];
 
   inherit cargoDeps;
@@ -383,14 +382,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ [
     (lib.mesonEnable "seccomp-sandboxing" withLibseccomp)
+    (lib.mesonEnable "dtrace-probes" withDtrace)
 
     (lib.mesonOption "store-dir" storeDir)
     (lib.mesonOption "state-dir" stateDir)
     (lib.mesonOption "sysconfdir" confDir)
   ]
-  ++ lib.optionals hasDtraceSupport [
-    (lib.mesonEnable "dtrace-probes" withDtrace)
-  ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     (lib.mesonOption "sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
   ]
