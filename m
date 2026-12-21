From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] lldpd: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:22:03 +0000
Message-ID: <605532.patch.22729cbc00be@nixpkgs.nixlore.dev>
In-Reply-To: <605532@nixpkgs.nixlore.dev>
References: <605532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605532/commits/22729cbc00be86e2b879a58a4e873c89e284366c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ll/lldpd/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ll/lldpd/package.nix b/pkgs/by-name/ll/lldpd/package.nix
index a778bb9f561e..3e336ce99937 100644
--- a/pkgs/by-name/ll/lldpd/package.nix
+++ b/pkgs/by-name/ll/lldpd/package.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-pie"
     "--with-snmp"
     "--with-systemdsystemunitdir=\${out}/lib/systemd/system"
+    "NETSNMP_CONFIG=${lib.getExe' (lib.getDev net-snmp) "net-snmp-config"}"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--with-launchddaemonsdir=no"
@@ -32,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-privsep-user=nobody"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     removeReferencesTo
@@ -43,11 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ];
 
-  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    # Yes, this works and is required for cross :'/
-    export PATH=$PATH:${net-snmp.dev}/bin
-  '';
-
   enableParallelBuilding = true;
 
   outputs = [
