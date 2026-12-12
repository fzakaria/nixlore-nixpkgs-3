From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.pyotp: add home-assistant.tests.components.otp to passthru.tests
Date: Sat, 12 Dec 2026 15:20:18 +0000
Message-ID: <601400.patch.63511d726b55@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/63511d726b5583296ecea2f51dc845bb05ea34de
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152018.i637rBYrjDZ4yhlwwNCeuyFDJ35T1BAaiQB5PRkobwM@z>

---
 pkgs/development/python-modules/pyotp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyotp/default.nix b/pkgs/development/python-modules/pyotp/default.nix
index 77ca2c4a0e9d..a268dbafe173 100644
--- a/pkgs/development/python-modules/pyotp/default.nix
+++ b/pkgs/development/python-modules/pyotp/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   hatch-vcs,
   hatchling,
+  home-assistant,
   unittestCheckHook,
 }:
 
@@ -28,6 +29,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pyotp" ];
 
+  passthru.tests = {
+    home-assistant = home-assistant.tests.components.otp;
+  };
+
   meta = {
     changelog = "https://github.com/pyauth/pyotp/blob/v${finalAttrs.version}/Changes.rst";
     description = "Python One Time Password Library";
