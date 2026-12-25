From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/54] linphonePackages.belcard: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:02 +0000
Message-ID: <607221.patch.ec0aec14bf37@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/ec0aec14bf37819845cfb6c952414af4cd8b716a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134402.f9zVNltmBUBLLNSnebAzthNXiCcLa576COVH2L7I95M@z>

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
