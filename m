From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 13.4.0 -> 13.4.1
Date: Tue, 22 Dec 2026 22:25:51 +0000
Message-ID: <606175.patch.3f650295e51f@nixpkgs.nixlore.dev>
In-Reply-To: <606175@nixpkgs.nixlore.dev>
References: <606175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606175/commits/3f650295e51fab427029834fd648c7918977cc2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index c64ffb307ef4..c75692b3d0cf 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "grafana";
-  version = "13.4.0";
+  version = "13.4.1";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -38,7 +38,7 @@ buildGo127Module (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-etDFHtjzbi1a5bMVO3RJTTFyWo/uFYG2HvhsLIuMP8U=";
+    hash = "sha256-bwd9UwflirlsMDSHE7EauL3AVqGA88TrW4xxOZC8FKE=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -61,12 +61,12 @@ buildGo127Module (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 4;
-    hash = "sha256-6+lZEZ+Lh/IGGyMWRwNSR/iCWYHL0tY5zHh+ibt4EKA=";
+    hash = "sha256-0fj/ZJSZiwkwnWzEmYb963seqyyBbSERd/N2c0foJIk=";
   };
 
   disallowedRequisites = [ finalAttrs.pnpmDeps ];
 
-  vendorHash = "sha256-7yVuz8z9hG/lcLc9BzWk2rdBzX9xao5gfnEh0HqURsQ=";
+  vendorHash = "sha256-uRUvRxNArdcOJnhR+bVwetCZsy0RFY7qnGjW0iZi6JU=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
