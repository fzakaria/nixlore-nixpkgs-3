From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] linphonePackages.belcard: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:32:20 +0000
Message-ID: <607759.patch.1993de598e90@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/1993de598e90e35482f98533d299068955d34373
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/linphone/belcard/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/belcard/default.nix b/pkgs/applications/networking/instant-messengers/linphone/belcard/default.nix
index 888f5c53c34a..d305de872d79 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/belcard/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/belcard/default.nix
@@ -22,14 +22,14 @@ mkLinphoneDerivation (finalAttrs: {
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [
-        "BelCard"
-      ];
     };
   };
 
   meta = {
     description = "C++ library to manipulate VCard standard format. Part of the Linphone project";
     license = lib.licenses.gpl3Only;
+    cmakeConfigModules = [
+      "BelCard"
+    ];
   };
 })
