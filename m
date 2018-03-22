From: "James Kay" <james@hadean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plover: 3.1.0 -> 3.1.1
Date: Thu, 22 Mar 2018 17:36:50 +0000
Message-ID: <37639.patch.fc7ed300d1aa@nixpkgs.nixlore.dev>
In-Reply-To: <37639@nixpkgs.nixlore.dev>
References: <37639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37639/commits/fc7ed300d1aafec35f9ea8437b0e6ef6f7669b3d
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 26 ++++++++++-------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index b8fa38268c38..19230a11426e 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -1,26 +1,22 @@
 { stdenv, fetchurl, python27Packages, wmctrl }:
 
-python27Packages.buildPythonPackage rec {
-  name = "plover-${version}";
-  version = "3.1.0";
+with python27Packages; buildPythonPackage rec {
+  name    = "plover-${version}";
+  version = "3.1.1";
 
   meta = with stdenv.lib; {
     description = "OpenSteno Plover stenography software";
     maintainers = with maintainers; [ twey kovirobi ];
-    license = licenses.gpl2;
+    license     = licenses.gpl2;
   };
 
   src = fetchurl {
-    url = "https://github.com/openstenoproject/plover/archive/v${version}.tar.gz";
-    sha256 = "1zdlgyjp93sfvk6by7rsh9hj4ijzplglrxpcpkcir6c3nq2bixl4";
+    url    = "https://github.com/openstenoproject/plover/archive/v${version}.tar.gz";
+    sha256 = "1hdg5491phx6svrxxsxp8v6n4b25y7y4wxw7x3bxlbyhaskgj53r";
   };
 
-  # This is a fix for https://github.com/pypa/pip/issues/3624 causing regression https://github.com/pypa/pip/issues/3781
-  postPatch = ''
-    substituteInPlace setup.py --replace " in sys_platform" " == sys_platform"
-    '';
-
-  buildInputs = with python27Packages; [ pytest mock ];
-  propagatedBuildInputs = with python27Packages; [ six setuptools pyserial appdirs hidapi
-    wxPython xlib wmctrl ];
-}
+  buildInputs           = [ pytest mock ];
+  propagatedBuildInputs = [
+    six setuptools pyserial appdirs hidapi wxPython xlib wmctrl
+  ];
+};
