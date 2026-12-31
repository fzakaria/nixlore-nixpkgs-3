From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] azurite: enable structuredAttrs, use tag
Date: Thu, 31 Dec 2026 04:00:23 +0000
Message-ID: <609704.patch.83898cf27242@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/83898cf272426c514907985f5e7221eec08a9b4b
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index e3a09b343ba3..832b30979256 100644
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
 
@@ -36,6 +36,8 @@ buildNpmPackage (finalAttrs: {
   # We ignore the scripts, and this does not change the output.
   npmFlags = [ "--ignore-scripts" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Lightweight server clone of Azure Storage that simulates most of the commands supported by it with minimal dependencies";
     homepage = "https://github.com/Azure/Azurite";
