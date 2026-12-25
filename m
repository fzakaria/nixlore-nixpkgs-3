From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/54] linphonePackages.bc-ispell: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:00 +0000
Message-ID: <607221.patch.7d18e482d2dc@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/7d18e482d2dc67d60458c810b44057dd5ed7adea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134400.XfWERomx9_NTXjHk3t6Hoej_jAUge3ssho9ehqBp6Go@z>

---
 .../instant-messengers/linphone/bc-ispell/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
index e9190be0a4b2..ebcbcea7a414 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-ispell/default.nix
@@ -44,9 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [
-        "ISpell"
-      ];
     };
   };
 
@@ -67,5 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       naxdy
     ];
+    cmakeConfigModules = [
+      "ISpell"
+    ];
   };
 })
