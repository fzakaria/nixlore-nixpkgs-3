From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: 2026.10.1 -> 2026.10.2
Date: Fri, 18 Dec 2026 16:17:02 +0000
Message-ID: <604278.patch.3840d1b33cdd@nixpkgs.nixlore.dev>
In-Reply-To: <604278@nixpkgs.nixlore.dev>
References: <604278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604278/commits/3840d1b33cdde5d668a86d0a682269cc3e9c144b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix/compare/v2026.10.1...v2026.10.2

Fixes: CVE-2026-154258, CVE-2026-154256, CVE-2026-154257, CVE-2026-154259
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
