From: "Lukas Gierth" <lukas.gierth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purple-ssh: 3.35.1 -> 3.38.0
Date: Fri, 18 Dec 2026 08:26:54 +0000
Message-ID: <604098.patch.a13f1bb2b823@nixpkgs.nixlore.dev>
In-Reply-To: <604098@nixpkgs.nixlore.dev>
References: <604098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604098/commits/a13f1bb2b8230a6eb845b24b99e05446bf245045
X-GitHub-Login: lukasgierth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/purple-ssh/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/purple-ssh/package.nix b/pkgs/by-name/pu/purple-ssh/package.nix
index eb9111f98b43..4dad085becae 100644
--- a/pkgs/by-name/pu/purple-ssh/package.nix
+++ b/pkgs/by-name/pu/purple-ssh/package.nix
@@ -14,7 +14,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "purple-ssh";
-  version = "3.35.1";
+  version = "3.38.0";
 
   __structuredAttrs = true;
   # mockito's tests bind a local socket.
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "erickochen";
     repo = "purple";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8krGreWSa8Qz8PUKr0LWWgYDTBQBRnAJwBXMVe8b1K0=";
+    hash = "sha256-nuK14wiYQgoeiM+ma7ALnvUzZpnjcGuv2fZ1doqN178=";
   };
 
-  cargoHash = "sha256-1at+hULawjqAmsegdYPOuZn+zWVUpWMn5rErfUsOPAQ=";
+  cargoHash = "sha256-tlCIuawrraqxMbD4LYv8oyrPwCM4dJ82OUgU4s70ql8=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -42,6 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export __NIX_DARWIN_SET_ENVIRONMENT_DONE=1
   '';
 
+  preBuild = ''
+    unset AWS_LC_SYS_USE_SYSTEM
+  '';
+
   nativeCheckInputs = [
     openssh
     writableTmpDirAsHomeHook
