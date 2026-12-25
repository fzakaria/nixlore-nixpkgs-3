From: "Aman Verma" <code@averms.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyp: skip python metadata check
Date: Fri, 25 Dec 2026 22:21:23 +0000
Message-ID: <607419.patch.f1af1cac5bb9@nixpkgs.nixlore.dev>
In-Reply-To: <607419@nixpkgs.nixlore.dev>
References: <607419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607419/commits/f1af1cac5bb90ec32c45f8fc66721f3ec4540e8f
X-GitHub-Login: averms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #586294, pythonMetadataCheckHook was made to also run on Python applications
like this one. I looked at how epy, gixy, isd (PR still open), everest-mons (PR
still open) --- other apps where the PyPI name is different from pname --- solve
this and the solution seems to be to opt out rather than change pname.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/py/pyp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
index 59d25253a9f6..db2c3f4b5a9a 100644
--- a/pkgs/by-name/py/pyp/package.nix
+++ b/pkgs/by-name/py/pyp/package.nix
@@ -48,6 +48,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "pyp" ];
 
+  # Python project is called pypyp
+  dontCheckPythonMetadata = true;
+
   meta = {
     homepage = "https://github.com/hauntsaninja/pyp";
     description = "Easily run Python at the shell";
