From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arelle: enable only on python 3.4
Date: Fri, 15 Sep 2017 12:55:24 +0000
Message-ID: <29421.patch.3ea2328e5133@nixpkgs.nixlore.dev>
In-Reply-To: <29421@nixpkgs.nixlore.dev>
References: <29421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29421/commits/3ea2328e5133d5c92e2feffe50ac4cd46c9b1bef
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.4 is the version suggested by arelle.org
---
 pkgs/development/python-modules/arelle/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index 2cf14192d09d..0f60b57b84a0 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -1,5 +1,6 @@
 { gui ? true,
   buildPythonPackage, fetchFromGitHub, lib,
+  isPy34,
   sphinx_1_2, lxml, isodate, numpy, pytest,
   tkinter ? null, py3to2,
   ... }:
@@ -20,6 +21,10 @@ in
 
 buildPythonPackage {
   name = "arelle-${version}${lib.optionalString (!gui) "-headless"}";
+  # Python 3.4 is the 'officially supported' version,
+  # see http://arelle.org/download/
+  # Python 2.7 seems feasible, but did not work out of the box.
+  disabled = !isPy34;
   inherit src;
   outputs = ["out" "doc"];
   postPatch = "rm testParser2.py";
