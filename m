From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-cache: 1.4.0 -> 1.4.0
Date: Thu, 31 Dec 2026 13:29:46 +0000
Message-ID: <609832.patch.a51b19e9d00e@nixpkgs.nixlore.dev>
In-Reply-To: <609832@nixpkgs.nixlore.dev>
References: <609832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609832/commits/a51b19e9d00ef9f556a551ea3e3147d3228d9f99
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/requests-cache/requests-cache/blob/v1.4.0/HISTORY.md
---
 .../python-modules/requests-cache/default.nix      | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/requests-cache/default.nix b/pkgs/development/python-modules/requests-cache/default.nix
index 8bc69aea42e6..088cd566c26b 100644
--- a/pkgs/development/python-modules/requests-cache/default.nix
+++ b/pkgs/development/python-modules/requests-cache/default.nix
@@ -7,7 +7,6 @@
   botocore,
   cattrs,
   fetchFromGitHub,
-  fetchpatch,
   itsdangerous,
   platformdirs,
   psutil,
@@ -31,25 +30,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "requests-cache";
-  version = "1.3.3";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "requests-cache";
     repo = "requests-cache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iqoP7NalipY3BXMQkh+lrzPtPQehYg3bB/3azgx0iuo=";
+    hash = "sha256-l6QqGsUj5hb0N3J6JByr/n43cZas15/ZrU0KRHevdwU=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "url-normalize-3.0.1-compat.patch";
-      url = "https://github.com/requests-cache/requests-cache/commit/2541eb8d8f513a1a70fdaa4daf8a17a8ee37b520.patch";
-      hash = "sha256-l6fsYynNqjG6+V8xyh/5bzkbScbjFOVrzrvyoV8O3PQ=";
-      excludes = [ "uv.lock" ];
-    })
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
