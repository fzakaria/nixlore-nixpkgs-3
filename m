From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/67] rocmPackages_10.rocm-docs-core: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:14 +0000
Message-ID: <598757.patch.4ecbd5f06ae4@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/4ecbd5f06ae432bdc2ef1896865bef1a18296cc3
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130514.N4JxQp5KRk6foJr8V6_6gyJgq5VGOC8_D0Sj1HRR90k@z>

---
 pkgs/development/rocm-modules/10/default.nix                | 2 +-
 pkgs/development/rocm-modules/10/rocm-docs-core/default.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index bac69c6b9d08..bd58cb17f8ed 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -83,7 +83,7 @@ let
       # TODO: init ROCmValidationSuite
       rdc = self.callPackage ./rdc { };
 
-      #rocm-docs-core = python3Packages.callPackage ./rocm-docs-core { };
+      rocm-docs-core = python3Packages.callPackage ./rocm-docs-core { };
 
       #aotriton = self.callPackage ./aotriton { stdenv = origStdenv; };
 
diff --git a/pkgs/development/rocm-modules/10/rocm-docs-core/default.nix b/pkgs/development/rocm-modules/10/rocm-docs-core/default.nix
index 851883723247..93437b48a876 100644
--- a/pkgs/development/rocm-modules/10/rocm-docs-core/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-docs-core/default.nix
@@ -21,7 +21,6 @@
   fastjsonschema,
 }:
 
-# FIXME: Move to rocmPackages_common
 buildPythonPackage (finalAttrs: {
   pname = "rocm-docs-core";
   version = "1.34.0";
