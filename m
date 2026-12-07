From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/67] rocmPackages_10.aqlprofile: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:58 +0000
Message-ID: <598757.patch.d932714568f9@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/d932714568f953c2e5fe37efd5273aba4b9d8b11
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130458.yWWpOiG-S5jSxNy24AEwEuFA1a7D5Y_JjdXwmJ0Mz7Q@z>

---
 pkgs/development/rocm-modules/10/aqlprofile/default.nix | 6 +++---
 pkgs/development/rocm-modules/10/default.nix            | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/aqlprofile/default.nix b/pkgs/development/rocm-modules/10/aqlprofile/default.nix
index 85e2e1f93166..09e8eaccbe7d 100644
--- a/pkgs/development/rocm-modules/10/aqlprofile/default.nix
+++ b/pkgs/development/rocm-modules/10/aqlprofile/default.nix
@@ -9,17 +9,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aqlprofile";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/aqlprofile"
       "shared"
     ];
-    hash = "sha256-74HjB5Ughu17rSRx9mfCCsPJI4TVyXnT4aU7vIbm7ak=";
+    hash = "sha256-zSEuoab8CAzRe5BW4kE6Fgn+TgfSpSBtGjcDCI6w5fY=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/aqlprofile";
 
diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 046b8d1b7f76..f8d118886fe1 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -78,7 +78,7 @@ let
       #  inherit (self) rocmUpdateScript;
       #};
 
-      #aqlprofile = self.callPackage ./aqlprofile { };
+      aqlprofile = self.callPackage ./aqlprofile { };
 
       #rdc = self.callPackage ./rdc { };
 
