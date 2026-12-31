From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aiocoap: 0.4.17 -> 0.4.18
Date: Thu, 31 Dec 2026 15:08:55 +0000
Message-ID: <609862.patch.08c0c340b3b9@nixpkgs.nixlore.dev>
In-Reply-To: <609862@nixpkgs.nixlore.dev>
References: <609862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609862/commits/08c0c340b3b9a5c417717c7fe831f07702fce61e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231150855.EMRkkSMqNVDhNtcoKESYErvmE-yESRhneKBlkNGmsoA@z>

Changelog: https://github.com/chrysn/aiocoap/releases/tag/0.4.18
---
 pkgs/development/python-modules/aiocoap/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiocoap/default.nix b/pkgs/development/python-modules/aiocoap/default.nix
index e97a1ac33322..f698483b8922 100644
--- a/pkgs/development/python-modules/aiocoap/default.nix
+++ b/pkgs/development/python-modules/aiocoap/default.nix
@@ -8,26 +8,26 @@
   fetchFromGitHub,
   filelock,
   ge25519,
+  hatchling,
   pygments,
   pytestCheckHook,
-  setuptools,
   termcolor,
   websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiocoap";
-  version = "0.4.17";
+  version = "0.4.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chrysn";
     repo = "aiocoap";
     tag = finalAttrs.version;
-    hash = "sha256-l9MChfvBTJn/ABTqrw4i+YUNGJnDZmOJS/kumImaa/s=";
+    hash = "sha256-mPUz+umZDkWrovPD+TFZeK4cpE7DNfsmA64ijTP5wNs=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   optional-dependencies = {
     oscore = [
