From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qreactor: update to 0.6.1
Date: Tue, 29 Dec 2026 21:14:02 +0000
Message-ID: <609126.patch.c21876aa929f@nixpkgs.nixlore.dev>
In-Reply-To: <609126@nixpkgs.nixlore.dev>
References: <609126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609126/commits/c21876aa929f1ae58c64052b392395bb78364f72
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to have been botched earlier
---
 pkgs/development/python-modules/qreactor/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
index 2792025fc9e9..7b78c1d8e584 100644
--- a/pkgs/development/python-modules/qreactor/default.nix
+++ b/pkgs/development/python-modules/qreactor/default.nix
@@ -7,7 +7,7 @@
   pyqt6,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "qreactor-unstable";
   version = "0.6.1";
   format = "setuptools";
@@ -15,8 +15,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "frmdstryr";
     repo = "qt-reactor";
-    rev = "364b3f561fb0d4d3938404d869baa4db7a982bf0";
-    hash = "sha256-MG257WMa0eUsdOM42PeWpEF/i5xCIcGhNug7Cx6PZdk=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VLd7iOfA5SKjLwL/89BpPamqK7GQf7F2JscxZQI/CE4=";
   };
 
   propagatedBuildInputs = [
@@ -34,4 +34,4 @@ buildPythonPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ raboof ];
   };
-}
+})
