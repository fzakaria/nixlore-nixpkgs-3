From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/92] pretix: 2026.10.1 -> 2026.10.2
Date: Fri, 18 Dec 2026 20:43:53 +0000
Message-ID: <604396.patch.045cd12b1273@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/045cd12b127395889f17f4c24d7ddacea6952c08
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix/compare/v2026.10.1...v2026.10.2

Fixes: CVE-2026-154258, CVE-2026-154256, CVE-2026-154257, CVE-2026-154259
(cherry picked from commit 3840d1b33cdde5d668a86d0a682269cc3e9c144b)
---
 pkgs/by-name/pr/pretix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index c0e3db3df63b..5979e38c96a6 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -41,14 +41,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pretix";
-  version = "2026.10.1";
+  version = "2026.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Uw6ZyFW6gtJbiRD2CMz55ePMnPqyCzIT2CPo7eZFWcs=";
+    hash = "sha256-7o2BcBgA89SZlrVDxHOxHmpkYcrbmlBc3ULn5Vqfe0g=";
   };
 
   patches = [
