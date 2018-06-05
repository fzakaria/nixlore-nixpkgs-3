From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] nixos/release-combined.nix: fix eval of tested job
Date: Tue, 05 Jun 2018 11:49:47 +0000
Message-ID: <41482.patch.b1a9f68ed075@nixpkgs.nixlore.dev>
In-Reply-To: <41482@nixpkgs.nixlore.dev>
References: <41482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41482/commits/b1a9f68ed0759c7d178f7a9d9d8c57fc7caab663
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bug introduced by e5be49aec1b3e05180ab957af98e61b4b86eecd7
---
 nixos/release-combined.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index deb28835968d..87929d65aadd 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -115,7 +115,10 @@ in rec {
         (all nixos.tests.nfs4)
         (all nixos.tests.openssh)
         (all nixos.tests.php-pcre)
-        (all nixos.tests.predictable-interface-names)
+        (all nixos.tests.predictable-interface-names.vm-test-run-predictableInterfaceNames)
+        (all nixos.tests.predictable-interface-names.vm-test-run-predictableInterfaceNames-with-networkd)
+        (all nixos.tests.predictable-interface-names.vm-test-run-unpredictableInterfaceNames)
+        (all nixos.tests.predictable-interface-names.vm-test-run-unpredictableInterfaceNames-with-networkd)
         (all nixos.tests.printing)
         (all nixos.tests.proxy)
         (all nixos.tests.sddm.default)
