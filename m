From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vpython: init at 6.11 (FIXME: the gui is all grey, no 3D objects)
Date: Fri, 31 Jul 2015 10:16:00 +0000
Message-ID: <9064.patch.6df294d3a127@nixpkgs.nixlore.dev>
In-Reply-To: <9064@nixpkgs.nixlore.dev>
References: <9064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9064/commits/6df294d3a127093296f5be912458a98fa110fbff
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VPython is the Python programming language plus a 3D graphics module
called "visual" originated by David Scherer in 2000. VPython makes it
easy to create navigable 3D displays and animations, even for those with
limited programming experience.

http://vpython.org/

Note that there is a warning when importing 'visual':

  >>> import visual
  /nix/store/...-wxPython-3.0.0.0/lib/python2.7/site-packages/wx-3.0-gtk2/wx/_core.py:16632:
  UserWarning: wxPython/wxWidgets release number mismatch
    warnings.warn("wxPython/wxWidgets release number mismatch")
---
 .../python-modules/vpython/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/vpython/default.nix

diff --git a/pkgs/development/python-modules/vpython/default.nix b/pkgs/development/python-modules/vpython/default.nix
new file mode 100644
index 000000000000..4dc951b0a97c
--- /dev/null
+++ b/pkgs/development/python-modules/vpython/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchzip, buildPythonPackage, pkgconfig, boost, gtkglextmm
+, pangox_compat, libXmu, numpy, wxPython30, polygon2, fonttools, ttfquery
+}:
+
+buildPythonPackage rec {
+  name = "vpython-${version}";
+  version = "6.11";
+
+  src = fetchzip {
+    name = "${name}-src";
+    url = "https://github.com/BruceSherwood/vpython-wx/archive/v${version}.tar.gz";
+    sha256 = "0ynyjwdz15s6dxsxb73zvqiz4ra1lc9wm0qr630dzin2h1sdm13j";
+  };
+
+  buildInputs = [ pkgconfig pangox_compat boost libXmu gtkglextmm ];
+
+  propagatedBuildInputs = [ numpy wxPython30 polygon2 fonttools ttfquery ];
+
+  # rename library dependency: boost_python-py<version> => boost_python
+  preBuild = ''
+    sed -i -e "s/boost_python-py.*/boost_python')/" setup.py
+  '';
+
+  meta = with stdenv.lib; {
+    description = "3D scientific visualization library";
+    longDescription = ''
+      VPython is the Python programming language plus a 3D graphics module
+      called "Visual" originated by David Scherer in 2000. VPython makes it
+      easy to create navigable 3D displays and animations, even for those with
+      limited programming experience. Because it is based on Python, it also
+      has much to offer for experienced programmers and researchers.
+    '';
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = [ maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57cf0298209b..59d5ad6b2380 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8741,6 +8741,11 @@ let
 
   slowaes = callPackage ../development/python-modules/slowaes { };
 
+  vpython = callPackage ../development/python-modules/vpython {
+    inherit (pythonPackages) numpy wxPython30 polygon2 fonttools ttfquery;
+    inherit (gnome2) gtkglextmm;
+  };
+
   wxPython = pythonPackages.wxPython;
   wxPython28 = pythonPackages.wxPython28;
 
