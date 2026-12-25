From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/54] libghostty-vt: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:15 +0000
Message-ID: <607221.patch.437dcbed00b8@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/437dcbed00b8033edd957d92f4d8628dc5ce4759
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134415.FbljeY0GM4TGa_J1tNsxNrcKfc0UpPvGEyVDq8FWfcM@z>

---
 pkgs/by-name/li/libghostty-vt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
index fe6d9d2acbf4..89bc7c237ccd 100644
--- a/pkgs/by-name/li/libghostty-vt/package.nix
+++ b/pkgs/by-name/li/libghostty-vt/package.nix
@@ -119,7 +119,6 @@ stdenv.mkDerivation (finalAttrs: {
       };
       cmake-config = testers.hasCmakeConfigModules {
         package = finalAttrs.finalPackage.dev;
-        moduleNames = [ "ghostty-vt" ];
         versionCheck = true;
       };
     };
@@ -133,6 +132,9 @@ stdenv.mkDerivation (finalAttrs: {
       "libghostty-vt"
       "libghostty-vt-static"
     ];
+    cmakeConfigModules = [
+      "ghostty-vt"
+    ];
     maintainers = with lib.maintainers; [
       domenkozar
       stepbrobd
