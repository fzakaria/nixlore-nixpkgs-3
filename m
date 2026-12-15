From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netbird-dashboard: 2.94.0 -> 2.102.1
Date: Tue, 15 Dec 2026 14:07:07 +0000
Message-ID: <602788.patch.ec9eca6f0cce@nixpkgs.nixlore.dev>
In-Reply-To: <602788@nixpkgs.nixlore.dev>
References: <602788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602788/commits/ec9eca6f0cceac707cc5dceaea5fccea2a40790e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird-dashboard/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/netbird-dashboard/package.nix b/pkgs/by-name/ne/netbird-dashboard/package.nix
index 9b794b967296..513271abcf18 100644
--- a/pkgs/by-name/ne/netbird-dashboard/package.nix
+++ b/pkgs/by-name/ne/netbird-dashboard/package.nix
@@ -6,17 +6,16 @@
 
 buildNpmPackage rec {
   pname = "netbird-dashboard";
-  version = "2.94.0";
+  version = "2.102.1";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "dashboard";
     rev = "v${version}";
-    hash = "sha256-kcGGqCFZtGog4BaKLHTTxz+90JlqUx5zt0TolwInaAo=";
+    hash = "sha256-fh4ePBydV0yAwLlasSbEjUwcxylFJndZfZLYGlG7nxM=";
   };
 
-  npmDepsHash = "sha256-oP01EmLkPK8EuAEc/Bh181uRoycmO2yvhCEII+FQdWM=";
-  npmFlags = [ "--legacy-peer-deps" ];
+  npmDepsHash = "sha256-SO5T7cPNx+k+gSVSMIRCIsEYJH0N5be5pWe6Anc6S8w=";
 
   installPhase = ''
     cp -R out $out
