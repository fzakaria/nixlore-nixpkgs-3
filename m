From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] azurite: enable structuredAttrs, use tag
Date: Mon, 28 Dec 2026 03:20:36 +0000
Message-ID: <608326.patch.83898cf27242@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/83898cf272426c514907985f5e7221eec08a9b4b
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032036.IVHXI1eTIYUsGb0-hW5y4q6E2yaHUkeJH5i5vQLE6ls@z>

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
