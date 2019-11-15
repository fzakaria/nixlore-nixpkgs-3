From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cherrypy: fix build
Date: Fri, 15 Nov 2019 00:27:43 +0000
Message-ID: <73432.patch.bc50af16a927@nixpkgs.nixlore.dev>
In-Reply-To: <73432@nixpkgs.nixlore.dev>
References: <73432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73432/commits/bc50af16a927f08529b374264ac21929dd3ec5c3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

recent python releases have problems with test_null_bytes. see
https://github.com/cherrypy/cherrypy/issues/1781

analogous to mainline's fix @ d57d67e1c48bf427524ac675540b3d5c7e43db42
---
 pkgs/development/python-modules/cherrypy/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
index 4a860c5510ca..1259aa67362c 100644
--- a/pkgs/development/python-modules/cherrypy/default.nix
+++ b/pkgs/development/python-modules/cherrypy/default.nix
@@ -43,8 +43,10 @@ in buildPythonPackage rec {
     # 3 out of 5 SignalHandlingTests need network access
     # test_2_File_Concurrency also fails upstream: https://github.com/cherrypy/cherrypy/issues/1306
     # ...and skipping it makes 2 other tests fail
+    # also skip test_null_bytes due to incompatibilities with lates pythons:
+    # https://github.com/cherrypy/cherrypy/issues/1781
     LANG=en_US.UTF-8 pytest -k "not SignalHandlingTests and not test_4_Autoreload \
-                            and not test_2_File_Concurrency and not test_3_Redirect and not test_4_File_deletion"
+                            and not test_2_File_Concurrency and not test_3_Redirect and not test_4_File_deletion and not test_null_bytes"
   '';
 
   meta = with lib; {
