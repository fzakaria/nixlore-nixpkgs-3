From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.trezor-agent: fetch from GitHub, remove unused dependencies
Date: Mon, 06 Jul 2026 07:37:00 +0000
Message-ID: <538899.patch.74505622a1cb@nixpkgs.nixlore.dev>
In-Reply-To: <538899@nixpkgs.nixlore.dev>
References: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899/commits/74505622a1cbf7495b3d10de391ce8a9c3d176b1
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260706073700.ajSZmqqZeZzDm29C1d53-m0vImr0QH2oz1bZZB2wfcc@z>

Also drop the obsolete trezor version constraint patch and add an
updateScript.

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01NeFHfk3qFdg4DP28YuCx9S
---
 .../python-modules/trezor-agent/default.nix   | 40 +++++++------------
 1 file changed, 15 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/trezor-agent/default.nix b/pkgs/development/python-modules/trezor-agent/default.nix
index f3671e45d787..e1083f7f61f0 100644
--- a/pkgs/development/python-modules/trezor-agent/default.nix
+++ b/pkgs/development/python-modules/trezor-agent/default.nix
@@ -1,52 +1,42 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   trezor,
   libagent,
-  ecdsa,
-  ed25519,
-  mnemonic,
-  keepkey,
-  semver,
   setuptools,
-  wheel,
   pinentry,
+  nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "trezor-agent";
   version = "0.13.0";
   format = "setuptools";
 
-  src = fetchPypi {
-    pname = "trezor_agent";
-    inherit version;
-    hash = "sha256-8zJKfFcI2w5AaC4nJyD12enax7Yige50DueCXmoj6P8=";
+  src = fetchFromGitHub {
+    owner = "romanz";
+    repo = "trezor-agent";
+    tag = "trezor/${finalAttrs.version}";
+    hash = "sha256-hoaMsdD0LRLF5F33ECYnBRxzmtydHxT1UOkVna1hLYA=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/agents/trezor";
+
   propagatedBuildInputs = [
     setuptools
     trezor
     libagent
-    ecdsa
-    ed25519
-    mnemonic
-    keepkey
-    semver
-    wheel
     pinentry
   ];
 
-  # relax dependency constraint
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "trezor[hidapi]>=0.12.0,<0.13" "trezor[hidapi]>=0.12.0,<0.14"
-  '';
-
   doCheck = false;
   pythonImportsCheck = [ "libagent" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=trezor/(.*)" ];
+  };
+
   meta = {
     description = "Using Trezor as hardware SSH agent";
     homepage = "https://github.com/romanz/trezor-agent";
@@ -57,4 +47,4 @@ buildPythonPackage rec {
       mmahut
     ];
   };
-}
+})
