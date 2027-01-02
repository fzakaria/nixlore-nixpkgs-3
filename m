From: "Kordian Bruck" <k@bruck.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wego: 2.4 -> 3.1.1
Date: Sat, 02 Jan 2027 11:09:34 +0000
Message-ID: <610512.patch.5e6aaecf292e@nixpkgs.nixlore.dev>
In-Reply-To: <610512@nixpkgs.nixlore.dev>
References: <610512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610512/commits/5e6aaecf292e5d91ae07426169bc87ddd8d55c90
X-GitHub-Login: kordianbruck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/schachmat/wego/compare/2.4...3.1.1
Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/we/wego/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/wego/package.nix b/pkgs/by-name/we/wego/package.nix
index 934e1ad8a152..9a7eff9ec4c2 100644
--- a/pkgs/by-name/we/wego/package.nix
+++ b/pkgs/by-name/we/wego/package.nix
@@ -1,26 +1,37 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "wego";
-  version = "2.4";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "schachmat";
     repo = "wego";
-    rev = finalAttrs.version;
-    sha256 = "sha256-RKVVOgM6eEWTHYb++AVTTjPLm/4R9SHFly4boRw9Ktw=";
+    tag = finalAttrs.version;
+    hash = "sha256-JUiVYHgXMhRVHgY3XPpyyYFq8+RN2agiqRyAQw0+pQU=";
   };
 
-  vendorHash = "sha256-PSl0bGzyG9XBZPi8+YzLNq3JEm7QtmfX0272xOgtbek=";
+  vendorHash = "sha256-65xkmL6eokQq36bh4tGsKxpV2B+Spojxc4B66f9FxGM=";
+
+  nativeBuildInputs = lib.optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform) installShellFiles;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/wego --man > wego.1
+    installManPage wego.1
+  '';
 
   meta = {
-    homepage = "https://github.com/schachmat/wego";
     description = "Weather app for the terminal";
+    homepage = "https://github.com/schachmat/wego";
+    changelog = "https://github.com/schachmat/wego/releases/tag/${finalAttrs.version}";
     license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ kordianbruck ];
     mainProgram = "wego";
   };
 })
