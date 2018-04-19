From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-small.nix: disable failing predictable-interface-names test
Date: Thu, 19 Apr 2018 08:55:56 +0000
Message-ID: <39141.patch.9231eae0c983@nixpkgs.nixlore.dev>
In-Reply-To: <39141@nixpkgs.nixlore.dev>
References: <39141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39141/commits/9231eae0c98303a63e04890a55a088f310a583e8
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove vm-test-run-predictableInterface-names-with-networkd from tested,
as it failed non-deterministically due to a race condition (#39069),
which kept the "small" channels from updating.

This temporary fix should be reverted after #39069 is fixed.
---
 nixos/release-small.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 4bfb9a423f7d..c14a5e56dbe3 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -41,9 +41,14 @@ in rec {
         nfs3
         openssh
         php-pcre
-        predictable-interface-names
+        #predictable-interface-names  # disabled because of #39069
         proxy
         simple;
+      # add the 3 sub-tests of predictable-interface-names not affected by #39069
+      inherit (nixos'.tests.predictable-interface-names)
+        vm-test-run-predictableInterfaceNames
+        vm-test-run-unpredictableInterfaceNames
+        vm-test-run-unpredictableInterfaceNames-with-networkd;
       installer = {
         inherit (nixos'.tests.installer)
           lvm
