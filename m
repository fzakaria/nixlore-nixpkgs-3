From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible: don't package bytecode of modules
Date: Tue, 29 Dec 2026 14:06:29 +0000
Message-ID: <608943.patch.416fd24c1f94@nixpkgs.nixlore.dev>
In-Reply-To: <608943@nixpkgs.nixlore.dev>
References: <608943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608943/commits/416fd24c1f94c45e531e050d13264774bf93a903
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/development/python-modules/ansible/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index b42c92e5a299..96b13d7e9193 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  python,
   setuptools,
   jmespath,
   jsonschema,
@@ -84,6 +85,13 @@ buildPythonPackage {
     ]
   );
 
+  postInstall = ''
+    # Modules are sent to managed hosts as source and are rarely imported on the controller, so
+    # their bytecode is mostly dead weight that takes up a large part of the closure.
+    find $out/${python.sitePackages}/ansible_collections \
+      -type d -path '*/plugins/modules/*' -name __pycache__ -prune -exec rm -r {} +
+  '';
+
   # don't try and fail to strip 48000+ non strippable files, it takes >5 minutes!
   dontStrip = true;
 
