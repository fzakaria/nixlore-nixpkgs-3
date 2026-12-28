From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaction-plugins.reaction-plugin-ipset: pin to llvmPackages_21
Date: Mon, 28 Dec 2026 17:07:55 +0000
Message-ID: <608584.patch.5ced24336738@nixpkgs.nixlore.dev>
In-Reply-To: <608584@nixpkgs.nixlore.dev>
References: <608584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608584/commits/5ced2433673843bc798d7a96a3c78f64ba02bada
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix b/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix
index 23ae70ee4f57..f03eb64b6828 100644
--- a/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix
+++ b/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix
@@ -1,14 +1,19 @@
 {
   ipset,
+  llvmPackages_21,
   pkg-config,
   rustPlatform,
   reaction,
   ...
 }:
+let
+  # bindgen 0.70.1 fails with libclang >= 22 (generates 1-byte opaque structs)
+  llvmPackages = llvmPackages_21;
+in
 reaction.mkReactionPlugin "reaction-plugin-ipset" {
   buildInputs = [ ipset ];
   nativeBuildInputs = [
-    rustPlatform.bindgenHook
+    (rustPlatform.bindgenHook.override { clang = llvmPackages.clang; })
     pkg-config
   ];
 }
