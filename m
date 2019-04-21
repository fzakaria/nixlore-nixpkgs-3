From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.box2d: fix build by moving swig2 to nativeBuildInputs
Date: Sun, 21 Apr 2019 23:11:41 +0000
Message-ID: <59993.patch.724348c56441@nixpkgs.nixlore.dev>
In-Reply-To: <59993@nixpkgs.nixlore.dev>
References: <59993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59993/commits/724348c564411121731fa13d38d75b580e5c9ed5
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/box2d/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/box2d/default.nix b/pkgs/development/python-modules/box2d/default.nix
index f1bd87126795..cd0087a84abf 100644
--- a/pkgs/development/python-modules/box2d/default.nix
+++ b/pkgs/development/python-modules/box2d/default.nix
@@ -20,7 +20,8 @@ buildPythonPackage rec {
     sed -i "s/'Box2D.tests' : 'tests'//" setup.py
   '';
 
-  buildInputs = [ swig2 pkgs-box2d ];
+  nativeBuildInputs = [ swig2 ];
+  buildInputs = [ pkgs-box2d ];
 
   # tests not included with pypi release
   doCheck = false;
