From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] azurite: enable structuredAttrs, use tag
Date: Sun, 27 Dec 2026 01:43:41 +0000
Message-ID: <607845.patch.e4db0a32bc9e@nixpkgs.nixlore.dev>
In-Reply-To: <607845@nixpkgs.nixlore.dev>
References: <607845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607845/commits/e4db0a32bc9eddf91794f64bfca93f248a0c6912
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index 6dfb5df9ae04..fce129ec8bfa 100644
--- a/pkgs/by-name/az/azurite/package.nix
+++ b/pkgs/by-name/az/azurite/package.nix
@@ -16,7 +16,7 @@ buildNpmPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "Azurite";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-gqWwUpUKaMzc9TiIhgubak+NQCX9dvqLQDg6Eysaw14=";
   };
 
@@ -38,6 +38,8 @@ buildNpmPackage (finalAttrs: {
   # We ignore the scripts, and this does not change the output.
   npmFlags = [ "--ignore-scripts" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Lightweight server clone of Azure Storage that simulates most of the commands supported by it with minimal dependencies";
     homepage = "https://github.com/Azure/Azurite";
