From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isd: skip python metadata check
Date: Fri, 25 Dec 2026 19:25:58 +0000
Message-ID: <607351.patch.2d99f4ac1977@nixpkgs.nixlore.dev>
In-Reply-To: <607351@nixpkgs.nixlore.dev>
References: <607351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607351/commits/2d99f4ac1977501c3716257bd6bad0cc69f02abb
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python project is isd-tui, so pythonMetadataCheckHook, which now
also checks applications, finds no metadata for the isd pname and
fails the build.

Assisted-by: Pi-Bolt (route/apex)
---
 pkgs/by-name/is/isd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/is/isd/package.nix b/pkgs/by-name/is/isd/package.nix
index ec0491bb0af4..68ef6e580fbf 100644
--- a/pkgs/by-name/is/isd/package.nix
+++ b/pkgs/by-name/is/isd/package.nix
@@ -10,6 +10,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.6.3";
   pyproject = true;
 
+  # Python project is called isd-tui
+  dontCheckPythonMetadata = true;
+
   src = fetchFromGitHub {
     owner = "kainctl";
     repo = "isd";
