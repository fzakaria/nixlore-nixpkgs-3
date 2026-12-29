From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiostreammagic: 2.13.2 -> 2.14.0
Date: Tue, 29 Dec 2026 22:07:13 +0000
Message-ID: <609159.patch.fa4577ed87c0@nixpkgs.nixlore.dev>
In-Reply-To: <609159@nixpkgs.nixlore.dev>
References: <609159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609159/commits/fa4577ed87c08d3f3b244b87afa4def7d492a637
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/noahhusby/aiostreammagic/releases/tag/2.14.0
---
 pkgs/development/python-modules/aiostreammagic/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiostreammagic/default.nix b/pkgs/development/python-modules/aiostreammagic/default.nix
index 7a1b53dad955..d090f0e4b81b 100644
--- a/pkgs/development/python-modules/aiostreammagic/default.nix
+++ b/pkgs/development/python-modules/aiostreammagic/default.nix
@@ -6,23 +6,26 @@
   mashumaro,
   orjson,
   poetry-core,
+  pyprojectVersionPatchHook,
   yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiostreammagic";
-  version = "2.13.2";
+  version = "2.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "noahhusby";
     repo = "aiostreammagic";
     tag = finalAttrs.version;
-    hash = "sha256-9HDQdzPq2YyVZ0GHmtJcK5ppk3OPNevYtlPK26hJ0TI=";
+    hash = "sha256-V9ddugpRa0PGoB8EOZ9tDqH5SKzqDt4SN3bDHJl3vRY=";
   };
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     mashumaro
