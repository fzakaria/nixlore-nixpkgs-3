From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttp-templates: 0.6.22 -> 0.6.24
Date: Thu, 31 Dec 2026 15:08:45 +0000
Message-ID: <609861.patch.9a55651295a5@nixpkgs.nixlore.dev>
In-Reply-To: <609861@nixpkgs.nixlore.dev>
References: <609861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609861/commits/9a55651295a5fcd1c278382fde1e66fcacf627b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dmulyalin/ttp_templates/releases/tag/0.6.24
---
 pkgs/development/python-modules/ttp-templates/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
index 637fd7fa3b8e..ed91c089a3be 100644
--- a/pkgs/development/python-modules/ttp-templates/default.nix
+++ b/pkgs/development/python-modules/ttp-templates/default.nix
@@ -4,22 +4,25 @@
   fetchFromGitHub,
   poetry-core,
   pydantic,
+  pyprojectVersionPatchHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ttp-templates";
-  version = "0.6.22";
+  version = "0.6.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmulyalin";
     repo = "ttp_templates";
     tag = finalAttrs.version;
-    hash = "sha256-fxeH/O4ujDUabwK2oyBUEjKxCY/jNTUJ799zZcS5Yjc=";
+    hash = "sha256-FT/6ZphpUadfreUjT/a33kiIi7KzOSjB0IkcY6tPFgk=";
   };
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [ pydantic ];
 
   postPatch = ''
