From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet: 4.92.1 -> 4.96.1
Date: Thu, 24 Dec 2026 11:07:59 +0000
Message-ID: <606859.patch.742b3dd1a327@nixpkgs.nixlore.dev>
In-Reply-To: <606859@nixpkgs.nixlore.dev>
References: <606859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606859/commits/742b3dd1a3277ca59158b27510a989c56b8ebc4e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
(cherry picked from commit 005935a8a01671991bce494c23303cf568775d43)
---
 pkgs/by-name/fl/fleet/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 3e94178e94c8..777e7012ced6 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -12,12 +12,12 @@
 }:
 let
   pname = "fleet";
-  version = "4.92.1";
+  version = "4.96.1";
   src = fetchFromGitHub {
     owner = "fleetdm";
     repo = "fleet";
     tag = "fleet-v${version}";
-    hash = "sha256-O6BXxILefLY8zAUGsiAGixcD35+mpm/631s6711A5RE=";
+    hash = "sha256-cwsxvan19BwG6IJ5ThcT4Zqm3JFldAadKCmhzYYI/Es=";
   };
 
   frontend = stdenvNoCC.mkDerivation {
@@ -32,12 +32,16 @@ let
 
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = src + "/yarn.lock";
-      hash = "sha256-ZhkCkaX6mzavOAfSyK81s6wVN59VvBkRVBfgIfw17vE=";
+      hash = "sha256-yKTz9aGcrcgopyqF3QUMX9sdJHEWRx8UfMUoiDhGDJY=";
     };
 
     NODE_ENV = "production";
     yarnBuildScript = "webpack";
 
+    preBuild = ''
+      yarn generate:osquery-sql-parser
+    '';
+
     installPhase = ''
       runHook preInstall
 
@@ -54,7 +58,7 @@ in
 buildGoModule (finalAttrs: {
   inherit pname version src;
 
-  vendorHash = "sha256-PdJ6oCLC5CNLAXCS5KSrCTxUNcSxYLrx4myZ1e1TR58=";
+  vendorHash = "sha256-FIPWgHmiqfeXhhMc4DsZed/ajQnhEuD1DMXe/88lG+I=";
 
   subPackages = [
     "cmd/fleet"
