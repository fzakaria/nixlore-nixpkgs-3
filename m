From: "Raphael Das Gupta" <raphael.das.gupta@hsr.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lektor: switch to fetchFromGitHub
Date: Fri, 15 Feb 2019 10:38:33 +0000
Message-ID: <55818.patch.ab493fbd28f9@nixpkgs.nixlore.dev>
In-Reply-To: <55818@nixpkgs.nixlore.dev>
References: <55818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55818/commits/ab493fbd28f9c21ddde099c61186aa38c951ad1b
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lektor/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
index 6eb84043d784..f47a98eaf2a2 100644
--- a/pkgs/development/python-modules/lektor/default.nix
+++ b/pkgs/development/python-modules/lektor/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , buildPythonPackage
-, fetchgit
+, fetchFromGitHub
 , click
 , watchdog
 , exifread
@@ -19,9 +19,10 @@ buildPythonPackage rec {
   pname = "lektor";
   version = "2.3";
 
-  src = fetchgit {
-    url = "https://github.com/lektor/lektor";
-    rev = "refs/tags/${version}";
+  src = fetchFromGitHub {
+    owner = "lektor";
+    repo = "lektor";
+    rev = "${version}";
     sha256 = "1n0ylh1sbpvi9li3g6a7j7m28njfibn10y6s2gayjxwm6fpphqxy";
   };
 
