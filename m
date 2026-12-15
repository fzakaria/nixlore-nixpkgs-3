From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Tue, 15 Dec 2026 14:40:02 +0000
Message-ID: <602795.patch.39e5eefa1def@nixpkgs.nixlore.dev>
In-Reply-To: <602795@nixpkgs.nixlore.dev>
References: <602795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602795/commits/39e5eefa1def1f2bf96836abb71c231d8255a6f3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvswitch/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 29ed0b5e82c7..ede7b243e21e 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -25,6 +25,7 @@
   python3,
   sphinxHook,
   tcpdump,
+  testers,
   unbound,
   util-linux,
   which,
@@ -162,11 +163,14 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       default = nixosTests.openvswitch;
       incus = nixosTests.incus-lts.openvswitch;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
 
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://www.openvswitch.org/releases/NEWS-${finalAttrs.version}.txt";
     description = "Multilayer virtual switch";
@@ -192,5 +196,11 @@ stdenv.mkDerivation (finalAttrs: {
       xddxdd
     ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "libovsdb"
+      "libopenvswitch"
+      "libofproto"
+      "libsflow"
+    ];
   };
 })
