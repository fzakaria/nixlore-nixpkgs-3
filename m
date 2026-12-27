From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] switch-to-configuration-ng: add updateScript
Date: Sun, 27 Dec 2026 09:17:01 +0000
Message-ID: <607971.patch.388aa30825b8@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/388aa30825b88c4baf7ed570447df38cc5eb1cac
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227091701.nNu8NhoDoaScVbalIcanCJ6tOvTs08XBcV7inMJzUJo@z>

---
 pkgs/by-name/sw/switch-to-configuration-ng/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
index a55924740b2e..5a7bfcd58737 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
@@ -2,6 +2,7 @@
   buildPackages,
   clippy,
   dbus,
+  inTreeCargoUpdater,
   lib,
   nixosTests,
   pkg-config,
@@ -30,6 +31,11 @@ rustPlatform.buildRustPackage {
     cargo clippy -- -Dwarnings
   '';
 
+  passthru.updateScript = inTreeCargoUpdater {
+    crateDir = ./.;
+    packageFile = ./package.nix;
+  };
+
   passthru.tests = {
     inherit (nixosTests)
       switchTest
