From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/67] rocmPackages_10.rocm-cmake: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:49 +0000
Message-ID: <598757.patch.5e2dc5e801b3@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/5e2dc5e801b3e1b3f4cd234cc65158c121397d24
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130449.t_Wke5kGcdaTYkEKcY29Ab-OhELX5EviCXnjx11QNP0@z>

---
 pkgs/development/rocm-modules/10/default.nix            | 2 +-
 pkgs/development/rocm-modules/10/rocm-cmake/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 7e8a6fc95dd3..2ad5f9310c63 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -47,7 +47,7 @@ let
     }
     ## clr ##
     // {
-      #  rocm-cmake = self.callPackage ./rocm-cmake { stdenv = origStdenv; };
+      rocm-cmake = self.callPackage ./rocm-cmake { stdenv = origStdenv; };
 
       rocm-core = self.callPackage ./rocm-core { stdenv = origStdenv; };
 
diff --git a/pkgs/development/rocm-modules/10/rocm-cmake/default.nix b/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
index dac12d5d0fcc..d90ec6430abd 100644
--- a/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-cmake";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-cmake";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-gY6jzIIN1pSXGbCMN6y35Q/VJgbIqWDRjD8aI/fc1L0=";
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-im6UO0crO0Jc27zkTsdvJYPHit8IGlw/vDPGrmP1XqY=";
   };
 
   nativeBuildInputs = [ cmake ];
