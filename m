From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.trezor-agent: modernize and fix packaging
Date: Mon, 06 Jul 2026 07:37:01 +0000
Message-ID: <538899.patch.13c648386f6a@nixpkgs.nixlore.dev>
In-Reply-To: <538899@nixpkgs.nixlore.dev>
References: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899/commits/13c648386f6a5f29dd3555a60f9e431c25ea2dba
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260706073701.7oTRHN3CxJgQM2JPOmreqi--DJPRC71oDEWPAKMe9io@z>

- Use pyproject = true with build-system/dependencies (nixpkgs convention)
- Fix pythonImportsCheck: trezor_agent, not libagent
- Add keyrings-alt for headless keyring backends
- Remove pinentry (belongs to libagent, not trezor-agent)
- Fix license to lgpl3Only (matches upstream)
- Update description to mention GPG/age support

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 .../python-modules/trezor-agent/default.nix   | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/trezor-agent/default.nix b/pkgs/development/python-modules/trezor-agent/default.nix
index e1083f7f61f0..2afeac644302 100644
--- a/pkgs/development/python-modules/trezor-agent/default.nix
+++ b/pkgs/development/python-modules/trezor-agent/default.nix
@@ -2,17 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   trezor,
   libagent,
-  setuptools,
-  pinentry,
+  keyrings-alt,
   nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "trezor-agent";
   version = "0.13.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "romanz";
@@ -23,24 +23,25 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/agents/trezor";
 
-  propagatedBuildInputs = [
-    setuptools
-    trezor
+  build-system = [ setuptools ];
+
+  dependencies = [
     libagent
-    pinentry
+    trezor
+    keyrings-alt
   ];
 
   doCheck = false;
-  pythonImportsCheck = [ "libagent" ];
+  pythonImportsCheck = [ "trezor_agent" ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=trezor/(.*)" ];
   };
 
   meta = {
-    description = "Using Trezor as hardware SSH agent";
+    description = "Using Trezor as hardware SSH/GPG/age agent";
     homepage = "https://github.com/romanz/trezor-agent";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [
       hkjn
       np
