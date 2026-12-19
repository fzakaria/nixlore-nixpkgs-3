From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rssguard: 5.3.0 -> 5.3.1
Date: Sat, 19 Dec 2026 18:44:38 +0000
Message-ID: <604756.patch.be0fa8b1fee4@nixpkgs.nixlore.dev>
In-Reply-To: <604756@nixpkgs.nixlore.dev>
References: <604756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604756/commits/be0fa8b1fee4dadbe99e40fba977c0067f0facc5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martinrotter/rssguard/compare/5.3.0...5.3.1

Changelog: https://github.com/martinrotter/rssguard/releases/tag/5.3.1
---
 pkgs/by-name/rs/rssguard/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 0115b3bc7c9b..e5bb3fd71e83 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -9,6 +9,7 @@
   mpv-unwrapped,
   nix-update-script,
   qt6,
+  tzdata,
   versionCheckHook,
   wrapGAppsHook4,
   writableTmpDirAsHomeHook,
@@ -17,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rssguard";
-  version = "5.3.0";
+  version = "5.3.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "martinrotter";
     repo = "rssguard";
     tag = finalAttrs.version;
-    hash = "sha256-7ek0pISGqBfnhNjykJ6rdgmvlrP3SibjvDAQQ3TRbkg=";
+    hash = "sha256-3gdDiq/OkTL0wxTwwiP6jMrB8fis4b8Mo0/LCitaS38=";
     fetchSubmodules = true;
   };
 
@@ -95,6 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   # App-level tests segfault on darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
+  # calendar tests need time zone data
+  preCheck = ''
+    export TZDIR=${tzdata}/share/zoneinfo
+  '';
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckKeepEnvironment = "HOME QT_QPA_PLATFORM";
@@ -107,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
       pname = "rssguard-article-extractor";
       inherit (finalAttrs) version src;
       modRoot = "resources/scripts/standalone/article-extractor";
-      hash = "sha256-ZIiz6iOQ8twqMCLGTXB02mnraJ9ub1bn3otg5h6yQQM=";
+      hash = "sha256-mPDbd7OCzFo9yugpzpkT4yMDekieOoyOiTV+leHWqfw=";
     };
     updateScript = nix-update-script { };
   };
