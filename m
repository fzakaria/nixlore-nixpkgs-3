From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/74] python3Packages.pytautulli: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:47 +0000
Message-ID: <608646.patch.45de5e00e648@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/45de5e00e6487076c4548764133faa2625aa3494
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201547.X1OdOR2lqKSJkYQs-d9M6bzxyQB2q-JRdWav04EemxQ@z>

---
 pkgs/development/python-modules/pytautulli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytautulli/default.nix b/pkgs/development/python-modules/pytautulli/default.nix
index 6ebf1dfab5fc..b3e4a4267065 100644
--- a/pkgs/development/python-modules/pytautulli/default.nix
+++ b/pkgs/development/python-modules/pytautulli/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   setuptools,
 }:
 
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ aiohttp ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytest9_1CheckHook ];
 
   checkInputs = [
     aresponses
