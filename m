From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ical: 14.3.1 -> 14.6.0
Date: Sun, 13 Dec 2026 23:24:07 +0000
Message-ID: <602116.patch.a48d47392878@nixpkgs.nixlore.dev>
In-Reply-To: <602116@nixpkgs.nixlore.dev>
References: <602116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602116/commits/a48d47392878ecf0aba7a47e8e976fdaad30ed70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/ical/compare/14.3.1...14.6.0

Changelog: https://github.com/allenporter/ical/releases/tag/14.6.0
---
 pkgs/development/python-modules/ical/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 9d32a8c33a98..1ffd4e3ffc74 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -8,24 +8,26 @@
   tzdata,
   pdoc,
   pydantic,
+  pyparsing,
   pytest-aiohttp,
   pytest-benchmark,
   pytestCheckHook,
   python-dateutil,
+  pyyaml,
   setuptools,
   syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ical";
-  version = "14.3.1";
+  version = "14.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "ical";
     tag = finalAttrs.version;
-    hash = "sha256-PqFeb+dPKC3BhHHREjME9PRVz6fU4W3EFok90Z8ETWU=";
+    hash = "sha256-8EDTL3R6pQdd0EoQFMwXxuGae4d70pvyk7+toOg748E=";
   };
 
   build-system = [ setuptools ];
@@ -44,9 +46,11 @@ buildPythonPackage (finalAttrs: {
     emoji
     freezegun
     pdoc
+    pyparsing
     pytest-aiohttp
     pytest-benchmark
     pytestCheckHook
+    pyyaml
     syrupy
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
