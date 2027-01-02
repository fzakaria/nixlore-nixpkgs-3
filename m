From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libation: switch to finalAttrs
Date: Sat, 02 Jan 2027 15:38:02 +0000
Message-ID: <610659.patch.7035acc29292@nixpkgs.nixlore.dev>
In-Reply-To: <610659@nixpkgs.nixlore.dev>
References: <610659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610659/commits/7035acc292924e0229c899db77c0687f2f57f626
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index e44d55e36b61..a0ef69be4d4a 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -15,18 +15,18 @@
   nix-update-script,
 }:
 
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: {
   pname = "libation";
   version = "14.3.7";
 
   src = fetchFromGitHub {
     owner = "LibationOrg";
     repo = "Libation";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lO7TkX9c2Qj7f324PmZ70VI/dcKeuznMUJldEsGbj3I=";
   };
 
-  sourceRoot = "${src.name}/Source";
+  sourceRoot = "${finalAttrs.src.name}/Source";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0_1xx;
 
@@ -79,7 +79,7 @@ buildDotnetModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/LibationOrg/Libation/releases/tag/v${version}";
+    changelog = "https://github.com/LibationOrg/Libation/releases/tag/v${finalAttrs.version}";
     description = "Audible audiobook manager";
     homepage = "https://github.com/LibationOrg/Libation";
     license = lib.licenses.gpl3Plus;
@@ -90,4 +90,4 @@ buildDotnetModule rec {
       theCapypara
     ];
   };
-}
+})
