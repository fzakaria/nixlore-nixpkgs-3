From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] rocmPackages_10.aotriton: enable for package set
Date: Tue, 29 Dec 2026 20:23:41 +0000
Message-ID: <609091.patch.377a32258136@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/377a322581361d1f326d533a56e9cda470a3d773
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/10/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index c82e502b37fd..1eaacb4c082f 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -85,7 +85,7 @@ let
 
       rocm-docs-core = python3Packages.callPackage ./rocm-docs-core { };
 
-      #aotriton = self.callPackage ./aotriton { stdenv = origStdenv; };
+      aotriton = self.callPackage ./aotriton { stdenv = origStdenv; };
 
       hipify = self.callPackage ./hipify {
         stdenv = origStdenv;
