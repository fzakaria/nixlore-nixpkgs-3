From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gate: 0.83.4 -> 0.84.17
Date: Sun, 13 Dec 2026 13:04:58 +0000
Message-ID: <601844.patch.1e5410033aa5@nixpkgs.nixlore.dev>
In-Reply-To: <601844@nixpkgs.nixlore.dev>
References: <601844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601844/commits/1e5410033aa54e291b0e7d2f662b8dc6fd174b77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
index 4158f87bbb77..2a19385855ca 100644
--- a/pkgs/by-name/ga/gate/package.nix
+++ b/pkgs/by-name/ga/gate/package.nix
@@ -7,19 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "gate";
-  version = "0.83.4";
+  version = "0.84.17";
 
   src = fetchFromGitHub {
     owner = "minekube";
     repo = "gate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V5A3RjiZ3D0qd3Ki1h/TC/8GouMTO+QFLNDbF0ZZNnY=";
+    hash = "sha256-FxHy6dxu8g6pI6OVFlsOFRLNuoaNGHR1/iGou0mk4EI=";
   };
 
   # go mod vendor fails on geyserlite and vialite: their optional //go:embed assets
   # (behind the geyserlite_embed and vialite_embed build tags) aren't in the modules
   proxyVendor = true;
-  vendorHash = "sha256-3PRurHB8hY/nfumXXW8W4oW/TNA4r98rlc6ROFEd8iQ=";
+  vendorHash = "sha256-WrR6PxxQFjO9F01JpdxweRmPFYGwqzgyY9UKVOVgBFk=";
 
   ldflags = [
     "-s"
