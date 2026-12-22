From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pymongo: migrate to github
Date: Tue, 22 Dec 2026 20:02:21 +0000
Message-ID: <606098.patch.c39f452b2f46@nixpkgs.nixlore.dev>
In-Reply-To: <606098@nixpkgs.nixlore.dev>
References: <606098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606098/commits/c39f452b2f464ffa305dde7392d5ed9339f68ee8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymongo/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymongo/default.nix b/pkgs/development/python-modules/pymongo/default.nix
index e6d11a32ee18..50eea777f342 100644
--- a/pkgs/development/python-modules/pymongo/default.nix
+++ b/pkgs/development/python-modules/pymongo/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   hatch-requirements-txt,
   setuptools,
@@ -21,10 +21,11 @@ buildPythonPackage (finalAttrs: {
   version = "4.17.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) version;
-    pname = "pymongo";
-    hash = "sha256-cP+gi6ZBRozAaM9GwGs08BqM40ifZBEwn8tc6r5rL8A=";
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = "mongo-python-driver";
+    tag = finalAttrs.version;
+    hash = "sha256-fttOJrCCawkGTMFujNxW/Jf5kUcCGUMHcUVBpneg9L4=";
   };
 
   build-system = [
