From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pygal: fix build by forcing pytest_3
Date: Fri, 03 May 2019 19:10:26 +0000
Message-ID: <60888.patch.4cf439c4162d@nixpkgs.nixlore.dev>
In-Reply-To: <60888@nixpkgs.nixlore.dev>
References: <60888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60888/commits/4cf439c4162da5141718db9880bc7174701d61bd
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygal/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
index b0d533f5d68d..004ebb99c117 100644
--- a/pkgs/development/python-modules/pygal/default.nix
+++ b/pkgs/development/python-modules/pygal/default.nix
@@ -4,7 +4,7 @@
 , isPyPy
 , flask
 , pyquery
-, pytest
+, pytest_3
 , pytestrunner
 , cairosvg
 , tinycss
@@ -26,14 +26,11 @@ buildPythonPackage rec {
   buildInputs = [
     flask
     pyquery
-
-    # Should be a check input, but upstream lists it under "setup_requires".
-    # https://github.com/Kozea/pygal/issues/430
-    pytestrunner
+    (pytestrunner.override {pytest = pytest_3;})
   ];
 
   checkInputs = [
-    pytest
+    pytest_3
   ];
 
   preCheck = ''
