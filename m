From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pygal: fix build by forcing pytest_3
Date: Sun, 14 Apr 2019 01:09:50 +0000
Message-ID: <59431.patch.84349b0da1e0@nixpkgs.nixlore.dev>
In-Reply-To: <59431@nixpkgs.nixlore.dev>
References: <59431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59431/commits/84349b0da1e08be7e274c8ad6bbae18d0cc3e6e3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygal/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
index b0d533f5d68d..c1d24afe80a1 100644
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
@@ -29,11 +29,11 @@ buildPythonPackage rec {
 
     # Should be a check input, but upstream lists it under "setup_requires".
     # https://github.com/Kozea/pygal/issues/430
-    pytestrunner
+    (pytestrunner.overrideAttrs (oldAttrs: oldAttrs // { pytest = pytest_3; }))
   ];
 
   checkInputs = [
-    pytest
+    pytest_3
   ];
 
   preCheck = ''
