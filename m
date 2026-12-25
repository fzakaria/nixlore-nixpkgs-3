From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/54] libghostty-vt: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:15 +0000
Message-ID: <607221.patch.1f276cc924e9@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/1f276cc924e9c1ecc517ec473a3361d521e640f9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134415.S8uP-KKW5r4DaOjhI09RvaQmSAhT2YVCxqaMhE6duJI@z>

---
 pkgs/by-name/li/libghostty-vt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
index 009f079e8507..cd56d62e0613 100644
--- a/pkgs/by-name/li/libghostty-vt/package.nix
+++ b/pkgs/by-name/li/libghostty-vt/package.nix
@@ -113,7 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
       };
       cmake-config = testers.hasCmakeConfigModules {
         package = finalAttrs.finalPackage.dev;
-        moduleNames = [ "ghostty-vt" ];
         versionCheck = true;
       };
     };
@@ -127,6 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
       "libghostty-vt"
       "libghostty-vt-static"
     ];
+    cmakeConfigModules = [
+      "ghostty-vt"
+    ];
     maintainers = with lib.maintainers; [ domenkozar ];
     platforms = zig_0_17.meta.platforms;
   };
