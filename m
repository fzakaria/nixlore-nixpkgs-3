From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki: 1.46.3 -> 1.46.5
Date: Fri, 18 Dec 2026 21:17:01 +0000
Message-ID: <604411.patch.29791e9ffd9b@nixpkgs.nixlore.dev>
In-Reply-To: <604411@nixpkgs.nixlore.dev>
References: <604411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604411/commits/29791e9ffd9bee8e441761844d3bf8a919a74a54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c341d8faa25f206d14cf63ca6111cd6d7dae062)
---
 nixos/modules/services/web-apps/mediawiki.nix | 2 +-
 pkgs/by-name/me/mediawiki/package.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index fa1db472ea8f..89fd792c3226 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -272,7 +272,7 @@ in
 
       # https://www.mediawiki.org/wiki/Compatibility#PHP
       phpPackage = mkPackageOption pkgs "php" { } // {
-        default = pkgs.php83.buildEnv {
+        default = pkgs.php84.buildEnv {
           extensions = { all, enabled }: enabled ++ (with all; [ apcu ]);
         };
       };
diff --git a/pkgs/by-name/me/mediawiki/package.nix b/pkgs/by-name/me/mediawiki/package.nix
index ecc64527600b..5d09784e7af3 100644
--- a/pkgs/by-name/me/mediawiki/package.nix
+++ b/pkgs/by-name/me/mediawiki/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mediawiki";
-  version = "1.46.3";
+  version = "1.46.5";
 
   src = fetchurl {
     url = "https://releases.wikimedia.org/mediawiki/${lib.versions.majorMinor version}/mediawiki-${version}.tar.gz";
-    hash = "sha256-x0mHzC2nyIw2RMEGomTMVYwwJvL5rWMqNGWSWvs6E5U=";
+    hash = "sha256-F4kGH3k8loPOD1DOCKR9M0TIwQWRuFZEleUzWfRKWPA=";
   };
 
   patches = [
