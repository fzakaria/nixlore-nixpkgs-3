From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.aiosendspin-mpris: 2.1.1 -> 3.1.0
Date: Wed, 23 Dec 2026 21:52:56 +0000
Message-ID: <606664.patch.da6b9c324d73@nixpkgs.nixlore.dev>
In-Reply-To: <606664@nixpkgs.nixlore.dev>
References: <606664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606664/commits/da6b9c324d73fa90c3180ae3bda7275b2a31e823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223215256.7CHW03vbDnleWBRG71RO_7lXk2m5_cHqsLz-R53ekms@z>

Diff: https://github.com/abmantis/aiosendspin-mpris/compare/v2.1.1...v3.1.0

Changelog: https://github.com/abmantis/aiosendspin-mpris/blob/refs/tags/v3.1.0/CHANGELOG.md
---
 .../python-modules/aiosendspin-mpris/default.nix         | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin-mpris/default.nix b/pkgs/development/python-modules/aiosendspin-mpris/default.nix
index e8cd12ebc0f2..e16e8dc942ab 100644
--- a/pkgs/development/python-modules/aiosendspin-mpris/default.nix
+++ b/pkgs/development/python-modules/aiosendspin-mpris/default.nix
@@ -4,21 +4,26 @@
   buildPythonPackage,
   fetchFromGitHub,
   mpris-api,
+  pyprojectVersionPatchHook,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin-mpris";
-  version = "2.1.1";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abmantis";
     repo = "aiosendspin-mpris";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hOF6rTm0pppk+J7tTVaLDK5C1ofGXz1YU6RVGm92geQ=";
+    hash = "sha256-fWhpTClyvbfRBijp2U7w/iKg2jU9hnSJWiLzUrQFs+0=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  pythonRelaxDeps = [ "aiosendspin" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
