From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.w3lib: 2.5.0 -> 2.6.0
Date: Wed, 30 Dec 2026 08:09:15 +0000
Message-ID: <609331.patch.4a293b2143df@nixpkgs.nixlore.dev>
In-Reply-To: <609331@nixpkgs.nixlore.dev>
References: <609331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609331/commits/4a293b2143df3cd63580eed6a99e199fff474d3a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230080915.MVRaOz6VUvy4KsQJ4KYAo6cwAUG4zD-1g2r0yDjmB5I@z>

Diff: https://github.com/scrapy/w3lib/compare/v2.5.0...v2.6.0

Changelog: https://github.com/scrapy/w3lib/blob/v2.6.0/NEWS
---
 pkgs/development/python-modules/w3lib/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/w3lib/default.nix b/pkgs/development/python-modules/w3lib/default.nix
index 40e66962902d..db57ec096a9c 100644
--- a/pkgs/development/python-modules/w3lib/default.nix
+++ b/pkgs/development/python-modules/w3lib/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  frostwork,
   hatchling,
   hypothesis,
   pytestCheckHook,
@@ -9,18 +10,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "w3lib";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scrapy";
     repo = "w3lib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FaH3NrQ1qAH3tJbIiAVeJXxiTjF7861kl3U5Ux3HrlU=";
+    hash = "sha256-/U5UOsvfjn56kGK7Ed1xRSLwaGUbHOtjYq2zRXE4ZPA=";
   };
 
   build-system = [ hatchling ];
 
+  dependencies = [
+    frostwork
+  ];
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
