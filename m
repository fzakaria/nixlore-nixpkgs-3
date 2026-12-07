From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/67] rocmPackages_10.half: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:59 +0000
Message-ID: <598757.patch.18597458de45@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/18597458de45559ae241a4ff7cd7485097471acf
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130459.sf5bmdptS03Zz70BYKGSzDPAh5xyYgMvADZxVAcuuTw@z>

---
 pkgs/development/rocm-modules/10/default.nix      | 2 +-
 pkgs/development/rocm-modules/10/half/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index f8d118886fe1..c1b8b72f997f 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -173,7 +173,7 @@ let
       #  inherit (self) composable_kernel rocm-toolchain;
       #};
 
-      #half = self.callPackage ./half { };
+      half = self.callPackage ./half { };
 
       #miopen = self.callPackage ./miopen {
       #  boost = boost179.override { enableStatic = true; };
diff --git a/pkgs/development/rocm-modules/10/half/default.nix b/pkgs/development/rocm-modules/10/half/default.nix
index 8541b82d596f..3e0c6b6566dd 100644
--- a/pkgs/development/rocm-modules/10/half/default.nix
+++ b/pkgs/development/rocm-modules/10/half/default.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "half";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "half";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     hash = "sha256-If9O5BEeymsLN+C0drZsPSxEWXpJTxeDBGNHNXSumm4=";
   };
 
