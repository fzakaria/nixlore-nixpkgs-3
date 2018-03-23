From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.grpcio: 1.9.1 -> 1.10.0; fix build
Date: Fri, 23 Mar 2018 22:39:06 +0000
Message-ID: <37716.patch.d3fd6b76726b@nixpkgs.nixlore.dev>
In-Reply-To: <37716@nixpkgs.nixlore.dev>
References: <37716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37716/commits/d3fd6b76726b98d57e3dad182f657692002d3527
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A slight dependency bump was needed in order to fix the build again.
Furthermore the dependency constraint for `protobuf` has been dropped in
order to support `pythonPackages.protobuf` properly.

See https://hydra.nixos.org/build/70683027/log
See ticket #36453
---
 pkgs/development/python-modules/grpcio/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index d1f0903238c7..ecf9ec428247 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -3,13 +3,17 @@
 
 buildPythonPackage rec {
   pname = "grpcio";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e7c43b5619deff48cc177c1b0618c4beeb2797f910f160e3c2035d5baf790a5d";
+    sha256 = "1075abnm2nrs69dycsiyi5h84g47yx389xiy9h96zwlvsdr589h3";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py --replace "'protobuf>=3.5.0.post1'" "'protobuf'"
+  '';
+
   propagatedBuildInputs = [ six protobuf ]
                         ++ lib.optionals (isPy26 || isPy27 || isPy34) [ enum34 ]
                         ++ lib.optionals (isPy26 || isPy27) [ futures ];
