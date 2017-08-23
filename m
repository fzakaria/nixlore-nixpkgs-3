From: "Glenn Searby" <glenn.searby@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Python linode-api: 4.1.1b2 -> 4.1.2b0
Date: Wed, 23 Aug 2017 14:01:13 +0000
Message-ID: <28505.patch.d89ca3d65bc3@nixpkgs.nixlore.dev>
In-Reply-To: <28505@nixpkgs.nixlore.dev>
References: <28505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28505/commits/d89ca3d65bc3a02307e7d3052bc2f1e52be2fd1f
X-GitHub-Login: GlennS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is needed as the web API which this Python client depends on
has changed and broken basic functionality.
---
 pkgs/development/python-modules/linode-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linode-api/default.nix b/pkgs/development/python-modules/linode-api/default.nix
index a89596828f6a..45c33f94b28a 100644
--- a/pkgs/development/python-modules/linode-api/default.nix
+++ b/pkgs/development/python-modules/linode-api/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "linode-api";
-  version = "4.1.1b2"; # NOTE: this is a beta, and the API may change in future versions.
+  version = "4.1.2b0"; # NOTE: this is a beta, and the API may change in future versions.
   name = "${pname}-${version}";
 
   disabled = (pythonOlder "2.7");
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1lfqsll3wv1wzn98ymmcbw0yawj8ab3mxniws6kaxf99jd4a0xp4";
+    sha256 = "19yzyb4sbxib8yxmrqm6d8i0fm8cims56q7kiq2ana26nbcm0gr4";
   };
 
   meta = {
