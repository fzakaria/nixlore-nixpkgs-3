From: "Alberth Matos" <alberth@matos.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] zapp: 1.0.2 -> 1.2.1
Date: Fri, 01 Jan 2027 09:52:49 +0000
Message-ID: <610097.patch.2654a08c493f@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/2654a08c493f5efa868372b251221135b1cc3ef8
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cacert to nativeCheckInputs on Linux, as suggested by Mr-Stoneman in review.

(cherry picked from commit 9e1af0ca59ac02bf6f7273d7d295e157a22604a5)
---
 pkgs/by-name/za/zapp/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zapp/package.nix b/pkgs/by-name/za/zapp/package.nix
index f07a600143b9..a37012f3552a 100644
--- a/pkgs/by-name/za/zapp/package.nix
+++ b/pkgs/by-name/za/zapp/package.nix
@@ -2,6 +2,7 @@
   lib,
   udev,
   stdenv,
+  cacert,
   pkg-config,
   rustPlatform,
   fetchFromGitHub,
@@ -11,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zapp";
-  version = "1.0.2";
+  version = "1.2.1";
 
   __structuredAttrs = true;
 
@@ -19,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zsa";
     repo = "zapp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K+L8Hyw8BFyYoHGofRJrZqwTwth3Q2ypAq3uj8rO57I=";
+    hash = "sha256-S2kDRBZKqHMxnyAVeXyKMszrgYcEUWtsjCPSXstzQgU=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     udev
   ];
 
-  cargoHash = "sha256-4MhPi6Ej37M+O7OE5sgzS7zhUhgawLEwxkNRSadwVcI=";
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    cacert
+  ];
+
+  cargoHash = "sha256-0+FVXlEoQgG99AuOOfS8F6NJSsyAahz8ClrH/8pDvno=";
   passthru.updateScript = nix-update-script { };
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
