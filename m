From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] switch-to-configuration-ng: add updateScript
Date: Sun, 27 Dec 2026 09:17:01 +0000
Message-ID: <607971.patch.0e9e6be53daf@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/0e9e6be53daf2a7507093cfd431994e310aff13e
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
