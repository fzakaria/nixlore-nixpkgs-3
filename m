From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud-notify_push: 1.4.2 -> 1.5.1
Date: Tue, 15 Dec 2026 14:53:01 +0000
Message-ID: <602800.patch.839b804f1a29@nixpkgs.nixlore.dev>
In-Reply-To: <602800@nixpkgs.nixlore.dev>
References: <602800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602800/commits/839b804f1a298a3f39b75790f41ce64f250b7c48
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-notify_push/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-notify_push/package.nix b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
index 70c0484c0030..4437cd594807 100644
--- a/pkgs/by-name/ne/nextcloud-notify_push/package.nix
+++ b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
@@ -16,16 +16,16 @@ rustPlatform.buildRustPackage rec {
   # in nixpkgs!
   # For that, check the `<dependencies>` section of `appinfo/info.xml`
   # in the app (https://github.com/nextcloud/notify_push/blob/main/appinfo/info.xml)
-  version = "1.4.2";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "nextcloud";
     repo = "notify_push";
     tag = "v${version}";
-    hash = "sha256-xkPcE01gtzbE95XimBWjvV500+rnAeb5we+iRce00o8=";
+    hash = "sha256-Cso6iCwwkH0lvQyFB56MnNE98Tke+xwvcKkiLE/bOdk=";
   };
 
-  cargoHash = "sha256-2tJ1rIw+NoVo9sh8qOtPszD55Gg8vjuX0jI2z9bunxo=";
+  cargoHash = "sha256-3L5x7FHxkSVojDU/6MouHIDxDki+0Kul1xlxdLpT+SE=";
 
   nativeBuildInputs = [
     pkg-config
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     app = fetchNextcloudApp {
       appName = "notify_push";
       appVersion = version;
-      hash = "sha256-S9LWLeLeOBTjmSl7wkQ+0SejynMOVAl2qVnAtaicw4A=";
+      hash = "sha256-AgjgVXi7g838C8Ho5QBDRcE74njRZNGHPe5/LNdbLrg=";
       license = "agpl3Plus";
       homepage = "https://github.com/nextcloud/notify_push";
       url = "https://github.com/nextcloud-releases/notify_push/releases/download/v${version}/notify_push-v${version}.tar.gz";
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage rec {
 
       buildAndTestSubdir = "test_client";
 
-      cargoHash = "sha256-2tJ1rIw+NoVo9sh8qOtPszD55Gg8vjuX0jI2z9bunxo=";
+      cargoHash = "sha256-3L5x7FHxkSVojDU/6MouHIDxDki+0Kul1xlxdLpT+SE=";
 
       meta = meta // {
         mainProgram = "test_client";
