From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/54] linphonePackages.bctoolbox: use meta.cmakeConfigModules, add meta.pkgConfigModules and test
Date: Fri, 25 Dec 2026 13:44:01 +0000
Message-ID: <607221.patch.9ce2ace73d1a@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/9ce2ace73d1a608d527056e7efa76ca18801f825
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134401.8xzJncnCxQdOfwrzFbpM4YtbNJ-MCF9F7ZEio2FoGU0@z>

---
 .../linphone/bctoolbox/default.nix                 | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix
index a770b51269ae..88e1d4a5a162 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix
@@ -28,11 +28,12 @@ mkLinphoneDerivation (finalAttrs: {
   strictDeps = true;
 
   passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+
     cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [
-        "BCToolbox"
-      ];
     };
 
     crypto = testers.runCommand {
@@ -55,5 +56,12 @@ mkLinphoneDerivation (finalAttrs: {
       naxdy
       raskin
     ];
+    pkgConfigModules = [
+      "bctoolbox"
+      "bctoolbox-tester"
+    ];
+    cmakeConfigModules = [
+      "BCToolbox"
+    ];
   };
 })
