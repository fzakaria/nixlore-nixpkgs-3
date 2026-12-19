From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] python3Packages.aioshelly: 14.8.0 -> 14.8.1
Date: Sat, 19 Dec 2026 22:23:38 +0000
Message-ID: <604828.patch.18a29dbd5638@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/18a29dbd56389b230d16c0b7916b8cad29e0d7d3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222338.8A9G2pKwk2DZ7nF6Fd_KMXdcWxOa4tsqBimoO1XPzeE@z>

Diff: https://github.com/home-assistant-libs/aioshelly/compare/14.8.0...14.8.1

Changelog: https://github.com/home-assistant-libs/aioshelly/releases/tag/14.8.1
---
 pkgs/development/python-modules/aioshelly/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index 7991b778c553..d6e0fda781e9 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -7,7 +7,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   habluetooth,
-  orjson,
+  meteorjson,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioshelly";
-  version = "14.8.0";
+  version = "14.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     tag = finalAttrs.version;
-    hash = "sha256-r65d448zbl5gS+37AEoTCABsnHGHTgAOt0zHecsRHMc=";
+    hash = "sha256-sGnc0NtyUAA1xyxaoolIDv1Io7AxvXV70IpIvNTP6WU=";
   };
 
   build-system = [ setuptools ];
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     bleak-retry-connector
     bluetooth-data-tools
     habluetooth
-    orjson
+    meteorjson
     yarl
     zeroconf
   ];
