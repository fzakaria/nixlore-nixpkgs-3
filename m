From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python3Packages.pywiim: 3.0.2 -> 3.0.17
Date: Wed, 23 Dec 2026 16:08:16 +0000
Message-ID: <606534.patch.9ac2f3b7b05f@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/9ac2f3b7b05f9d18745a5bf2d68ec3544fffced6
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160816.9imN09JV0ITQcj_tV6hIMohnkS3OidyJwxMaClfpT84@z>

Changelog: https://github.com/mjcumming/pywiim/blob/v3.0.17/CHANGELOG.md
---
 pkgs/development/python-modules/pywiim/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywiim/default.nix b/pkgs/development/python-modules/pywiim/default.nix
index e29946d39e2b..c2158f4399f8 100644
--- a/pkgs/development/python-modules/pywiim/default.nix
+++ b/pkgs/development/python-modules/pywiim/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pytestCheckHook,
   setuptools,
+  gitMinimal,
 
   # deps
   aiohttp,
@@ -23,14 +24,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pywiim";
-  version = "3.0.2";
+  version = "3.0.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjcumming";
     repo = "pywiim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3KnRiTDXWxIpVg+FQZOlH61pgmgkMe83GKTvtVuEFh8=";
+    hash = "sha256-7w7EJu+RFOTd25K6n5As9UMyJXXL3O9sLCRukRLt5mU=";
   };
 
   build-system = [
@@ -60,6 +61,8 @@ buildPythonPackage (finalAttrs: {
     pytest-cov-stub
     pytest-xdist
     pyyaml
+
+    gitMinimal
   ]
   ++ finalAttrs.passthru.optional-dependencies.mcp;
 
