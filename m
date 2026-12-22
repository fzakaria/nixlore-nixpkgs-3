From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] _64gram: 1.2.15 -> 1.2.16
Date: Tue, 22 Dec 2026 19:44:12 +0000
Message-ID: <606092.patch.97af450a8e26@nixpkgs.nixlore.dev>
In-Reply-To: <606092@nixpkgs.nixlore.dev>
References: <606092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606092/commits/97af450a8e2644b016a46a88b14122f0a0415145
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TDesktop-x64/tdesktop/compare/v1.2.15...v1.2.16

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.2.16
---
 pkgs/by-name/_6/_64gram/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 2fcb097b5d88..e7c5809cd599 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   telegram-desktop,
+  rustPlatform,
   withWebkit ? true,
 }:
 
@@ -10,16 +11,22 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.2.15";
+    version = "1.2.16";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-DqVvLH9Vwn80gFpF+ASzx2T4j/NCSDfAtcKNDhcs6N4=";
+      hash = "sha256-TtPaE0uXuhChLzup1QyXPItXjHIC4M09M6efs1OkG44=";
       fetchSubmodules = true;
     };
 
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit pname version src;
+      inherit (old) cargoRoot;
+      hash = "sha256-NAjFvRuwebJ3sWVNhnEfyzBa3i8MTFG3lHJ7f3Keqb4=";
+    };
+
     meta = {
       description = "Unofficial Telegram Desktop providing Windows 64bit build and extra features";
       license = lib.licenses.gpl3Only;
