From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.13.11 -> 1.13.12
Date: Thu, 17 Dec 2026 23:27:50 +0000
Message-ID: <603994.patch.0f0dac0eb318@nixpkgs.nixlore.dev>
In-Reply-To: <603994@nixpkgs.nixlore.dev>
References: <603994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603994/commits/0f0dac0eb3184b865646eec2ae6dfb0e88b95e3d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.13.11...v1.13.12

Changelog: https://github.com/opentofu/opentofu/blob/v1.13.12/CHANGELOG.md
---
 pkgs/by-name/op/opentofu/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 9186c35151f0..5119bafc0ad0 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -16,16 +16,16 @@
 let
   package = buildGoModule (finalAttrs: {
     pname = "opentofu";
-    version = "1.13.11";
+    version = "1.13.12";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-4Chc/JwbuB244bPHdP2yGqNId2aERPvZQNEKQP/4yU0=";
+      hash = "sha256-NB1OTQ8zo8wYt71mllJ03Baq+T41Dq+fVlbgPblcBng=";
     };
 
-    vendorHash = "sha256-NwHu+t6GFPCGMLt9PHdz+PMAzcrUBGXwmi5vvl2NsEw=";
+    vendorHash = "sha256-N9ZaS/6VvIdPPm5U6K+sTqh3PpRvV8KmKJo7dxL56hI=";
     ldflags = [
       "-s"
       "-w"
@@ -36,6 +36,10 @@ let
     nativeBuildInputs = [ installShellFiles ];
     patches = [ ./provider-path-1_12.patch ];
 
+    postPatch = ''
+      substituteInPlace go.mod --replace-fail "go 1.27.5" "go 1.27"
+    '';
+
     passthru = {
       inherit plugins;
       tests = {
