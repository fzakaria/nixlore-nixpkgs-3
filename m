From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/tests/openssh: add jemalloc and mimalloc variants
Date: Tue, 29 Dec 2026 21:04:47 +0000
Message-ID: <609116.patch.bc806b0a31b0@nixpkgs.nixlore.dev>
In-Reply-To: <609116@nixpkgs.nixlore.dev>
References: <609116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609116/commits/bc806b0a31b01ed37d4f2c63c24754aeb1d7127a
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7eabb8c367155bbaf8d1f977cdbe9dbe0177f365)
---
 nixos/tests/all-tests.nix                | 15 ++++++++++++++-
 nixos/tests/openssh.nix                  |  8 ++++++--
 pkgs/tools/networking/openssh/common.nix |  2 ++
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cb0422d0c14d..ff91076c480c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1406,7 +1406,20 @@ in
   opensmtpd = handleTest ./opensmtpd.nix { };
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix { };
   opensnitch = runTest ./opensnitch.nix;
-  openssh = runTest ./openssh.nix;
+  openssh = runTest {
+    imports = [ ./openssh.nix ];
+    _module.args.testName = "openssh";
+  };
+  openssh-jemalloc = runTest {
+    imports = [ ./openssh.nix ];
+    _module.args.testName = "openssh-jemalloc";
+    defaults.environment.memoryAllocator.provider = "jemalloc";
+  };
+  openssh-mimalloc = runTest {
+    imports = [ ./openssh.nix ];
+    _module.args.testName = "openssh-mimalloc";
+    defaults.environment.memoryAllocator.provider = "mimalloc";
+  };
   openstack-image-metadata =
     (handleTestOn [ "x86_64-linux" ] ./openstack-image.nix { }).metadata or { };
   openstack-image-userdata =
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 161191b6350c..703a37d538d1 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -1,4 +1,8 @@
-{ pkgs, ... }:
+{
+  testName,
+  pkgs,
+  ...
+}:
 
 let
   inherit (import ./ssh-keys.nix pkgs)
@@ -9,7 +13,7 @@ let
     ;
 in
 {
-  name = "openssh";
+  name = testName;
   meta = with pkgs.lib.maintainers; {
     maintainers = [ aszlig ];
   };
diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index bffd54115ebe..1402fd651768 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -279,6 +279,8 @@ stdenv.mkDerivation (finalAttrs: {
       {
         borgbackup-integration = withThisSsh nixosTests.borgbackup;
         nixosTest = withThisSsh nixosTests.openssh;
+        nixosTest-jemalloc = withThisSsh nixosTests.openssh-jemalloc;
+        nixosTest-mimalloc = withThisSsh nixosTests.openssh-mimalloc;
         initrd-network-openssh = withThisSsh nixosTests.systemd-initrd-networkd-ssh;
         openssh = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
           pname = previousAttrs.pname + "-test";
