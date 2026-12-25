From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/54] kagen: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:13 +0000
Message-ID: <607221.patch.437fd07d34d4@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/437fd07d34d48d166540938fbb78e22c67868297
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134413.Ihh-h4siLngXYqsRdrymYdpW2Oq-UG1cNxCdbrAZ2KY@z>

---
 pkgs/by-name/ka/kagen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kagen/package.nix b/pkgs/by-name/ka/kagen/package.nix
index 37bef00113f4..941ff30f8ef4 100644
--- a/pkgs/by-name/ka/kagen/package.nix
+++ b/pkgs/by-name/ka/kagen/package.nix
@@ -78,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "KaGen" ];
         package = finalAttrs.finalPackage;
       };
     };
@@ -97,5 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ qbisi ];
+    cmakeConfigModules = [ "KaGen" ];
   };
 })
