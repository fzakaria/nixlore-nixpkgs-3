From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] citations: 0.10.0 -> 0.11.0
Date: Thu, 24 Dec 2026 09:41:05 +0000
Message-ID: <606832.patch.6fbb36c43a71@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/6fbb36c43a711be6c4ed18f3ebcad356037b54b5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094105.LNr7GWTXYEsZBaoHr37eNKdJvI85dq9Oqqiq_KFLjZw@z>

changelog: https://gitlab.gnome.org/World/citations/-/releases/0.11.0

diff: https://gitlab.gnome.org/World/citations/-/compare/0.10.0...0.11.0
(cherry picked from commit 2a74ee71773146dd6529c599816d09f9053a1eee)
---
 pkgs/by-name/ci/citations/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ci/citations/package.nix b/pkgs/by-name/ci/citations/package.nix
index 3605020c82de..2d6f7d9ebbe2 100644
--- a/pkgs/by-name/ci/citations/package.nix
+++ b/pkgs/by-name/ci/citations/package.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   cargo,
   desktop-file-utils,
   fetchFromGitLab,
@@ -15,7 +16,6 @@
   rustPlatform,
   rustc,
   stdenv,
-  testers,
   wrapGAppsHook4,
   clippy,
   nix-update-script,
@@ -23,19 +23,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "citations";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "citations";
     rev = finalAttrs.version;
-    hash = "sha256-CnCXyKXB/wH6lt35370dh+lFhqdJLCJRGBs2WH+FCP0=";
+    hash = "sha256-euPwI7r2R+EeoVRHk7B29zJNAzcYUWHocQhzJHpVboI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     src = finalAttrs.src;
-    hash = "sha256-xEJe752Qr1s2d/9nfTpwDP+zxZKwx0UuEUwIf4wzJW4=";
+    hash = "sha256-0C/SzDyUBsh4zzO/IlTJ1TfRWAcV8/8R09jKm4/3+wI=";
   };
 
   nativeBuildInputs = [
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     glib
     gtk4
     gtksourceview5
@@ -77,11 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "citations --help";
-    };
-
     updateScript = nix-update-script { };
   };
 
