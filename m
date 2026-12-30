From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.h2: fix tests with hyperframe 6.2
Date: Wed, 30 Dec 2026 04:58:22 +0000
Message-ID: <609281.patch.5d1593a5732f@nixpkgs.nixlore.dev>
In-Reply-To: <609281@nixpkgs.nixlore.dev>
References: <609281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609281/commits/5d1593a5732fa84ca6ab9902ecbe6f4637ccc712
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h2/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/h2/default.nix b/pkgs/development/python-modules/h2/default.nix
index f6a0f137d3f7..4f5387ce04e4 100644
--- a/pkgs/development/python-modules/h2/default.nix
+++ b/pkgs/development/python-modules/h2/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   hpack,
   hyperframe,
@@ -21,6 +22,21 @@ buildPythonPackage rec {
     hash = "sha256-ezyvCgsMYfu4s9BH6K60sFflyw29NEN3rSlxAkDOdvs=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix hyperframe-6.2-test-compatibility.patch";
+      url = "https://github.com/python-hyper/h2/commit/2d42022a7d53116d7de25d23e70319c6b8436dc8.patch";
+      excludes = [ "CHANGELOG.rst" ];
+      hash = "sha256-c9fY5uqFU3OLfc1QUgo7RdI3g6XRyPoeU4RaZoPVOUw=";
+    })
+    (fetchpatch {
+      name = "hyperframe-6.2-compat.patch";
+      url = "https://github.com/python-hyper/h2/commit/68aa5916bb56a79bbda9fb4f6608715d253f73d1.patch";
+      includes = [ "tests/test_basic_logic.py" ];
+      hash = "sha256-4c2JGJAtbH2Xkcf4BDiPevVDIEzIjzpq1qSEfrqurk8=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
