From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corosync: enable strictDeps, structuredAttrs, modernize
Date: Tue, 15 Dec 2026 14:04:44 +0000
Message-ID: <602786.patch.6afe0cb078f9@nixpkgs.nixlore.dev>
In-Reply-To: <602786@nixpkgs.nixlore.dev>
References: <602786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602786/commits/6afe0cb078f92b1ce53b2aec7f93731c830578ec
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corosync/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/co/corosync/package.nix b/pkgs/by-name/co/corosync/package.nix
index a83bb61cd856..86b8ed9cd7ab 100644
--- a/pkgs/by-name/co/corosync/package.nix
+++ b/pkgs/by-name/co/corosync/package.nix
@@ -5,6 +5,7 @@
   fetchpatch2,
   makeWrapper,
   pkg-config,
+  bashNonInteractive,
   kronosnet,
   nss,
   nspr,
@@ -19,6 +20,7 @@
   enableMonitoring ? false,
   enableSnmp ? false,
   nixosTests,
+  testers,
 }:
 
 let
@@ -47,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     kronosnet
     nss
     nspr
@@ -58,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optional enableMonitoring libstatgrab
   ++ optional enableSnmp net-snmp;
 
+  strictDeps = true;
+
   configureFlags = [
     "--sysconfdir=/etc"
     "--localstatedir=/var"
@@ -100,8 +105,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit (nixosTests) pacemaker;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://corosync.org/";
     description = "Group Communication System with features for implementing high availability within applications";
@@ -111,5 +119,15 @@ stdenv.mkDerivation (finalAttrs: {
       montag451
       ryantm
     ];
+    pkgConfigModules = [
+      "libcmap"
+      "libcpg"
+      "libquorum"
+      "libcorosync_common"
+      "corosync"
+      "libvotequorum"
+      "libsam"
+      "libcfg"
+    ];
   };
 })
