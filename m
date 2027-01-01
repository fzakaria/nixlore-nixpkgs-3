From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monado: 25.1.0 -> 26.0.0
Date: Fri, 01 Jan 2027 12:52:10 +0000
Message-ID: <610138.patch.fc7dfb180175@nixpkgs.nixlore.dev>
In-Reply-To: <610138@nixpkgs.nixlore.dev>
References: <610138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610138/commits/fc7dfb1801750ac10de3a0fb9def1206ffeead5c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/monado/monado/-/releases/v26.0.0

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 13044e4dcb41c18016f2776c55e36e4864dddf55)
---
 pkgs/by-name/mo/monado/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 7adcd5e822da..340c5932bb79 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -64,7 +64,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monado";
-  version = "25.1.0";
+  version = "26.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -74,19 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "monado";
     repo = "monado";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hUSm76PV+FhvzhiYMUbGcNDQMK1TZCPYh1PNADJmdSU=";
+    hash = "sha256-5RaBUiEuNLmIEe6+QZi+isWnC7JmKD8DdFdpLjmP3C8=";
   };
 
-  patches = [
-    # Resolves issues with wayvr
-    # See https://github.com/NixOS/nixpkgs/pull/489154#issuecomment-4018732528
-    (fetchpatch {
-      name = "monado-cylinder-aspectRatio.patch";
-      url = "https://gitlab.freedesktop.org/monado/monado/-/commit/69834fe93b84640170f8efa54b4700e5e0dc03c1.diff";
-      hash = "sha256-6lD4j7CMQk52btfxD8hOm0GWZaOxSgc1jel9hyXqktA=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     doxygen
