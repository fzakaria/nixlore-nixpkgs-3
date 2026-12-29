From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qreactor: update to 0.6.1
Date: Tue, 29 Dec 2026 21:14:02 +0000
Message-ID: <609126.patch.5111e9b69616@nixpkgs.nixlore.dev>
In-Reply-To: <609126@nixpkgs.nixlore.dev>
References: <609126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609126/commits/5111e9b69616977191d1235e5871762e302a0c81
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to have been botched earlier
---
 .../python-modules/qreactor/default.nix         | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
index 2792025fc9e9..edcecbe5344e 100644
--- a/pkgs/development/python-modules/qreactor/default.nix
+++ b/pkgs/development/python-modules/qreactor/default.nix
@@ -2,24 +2,29 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   twisted,
   qtpy,
   pyqt6,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "qreactor-unstable";
   version = "0.6.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frmdstryr";
     repo = "qt-reactor";
-    rev = "364b3f561fb0d4d3938404d869baa4db7a982bf0";
-    hash = "sha256-MG257WMa0eUsdOM42PeWpEF/i5xCIcGhNug7Cx6PZdk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VLd7iOfA5SKjLwL/89BpPamqK7GQf7F2JscxZQI/CE4=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     twisted
     qtpy
   ];
@@ -34,4 +39,4 @@ buildPythonPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ raboof ];
   };
-}
+})
