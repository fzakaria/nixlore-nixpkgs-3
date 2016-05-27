From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pythonPackages.wxPython28: remove package
Date: Fri, 27 May 2016 19:31:48 +0000
Message-ID: <15764.patch.253634c4acb7@nixpkgs.nixlore.dev>
In-Reply-To: <15764@nixpkgs.nixlore.dev>
References: <15764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15764/commits/253634c4acb7f29cae84065a4ba70f2bf0ccf582
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wxPython/2.8.nix           | 39 -------------------
 pkgs/top-level/python-packages.nix            |  4 --
 2 files changed, 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wxPython/2.8.nix

diff --git a/pkgs/development/python-modules/wxPython/2.8.nix b/pkgs/development/python-modules/wxPython/2.8.nix
deleted file mode 100644
index 12027f54ff82..000000000000
--- a/pkgs/development/python-modules/wxPython/2.8.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ fetchurl
-, lib
-, pythonPackages
-, openglSupport ? true
-, libX11
-, wxGTK
-, pkgconfig
-}:
-
-assert wxGTK.unicode;
-
-with pythonPackages;
-
-buildPythonPackage rec {
-  name = "wxPython-${version}";
-  version = "2.8.12.1";
-
-  disabled = isPy3k || isPyPy;
-  doCheck = false;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/wxpython/wxPython-src-${version}.tar.bz2";
-    sha256 = "1l1w4i113csv3bd5r8ybyj0qpxdq83lj6jrc5p7cc10mkwyiagqz";
-  };
-
-  propagatedBuildInputs = [ pkgconfig wxGTK (wxGTK.gtk) libX11 ]  ++ lib.optional openglSupport pyopengl;
-  preConfigure = "cd wxPython";
-
-  NIX_LDFLAGS = "-lX11 -lgdk-x11-2.0";
-
-  buildPhase = "";
-
-  installPhase = ''
-    ${python.interpreter} setup.py install WXPORT=gtk2 NO_HEADERS=1 BUILD_GLCANVAS=${if openglSupport then "1" else "0"} UNICODE=1 --prefix=$out
-    wrapPythonPrograms
-  '';
-
-  passthru = { inherit wxGTK openglSupport; };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index afff567aed26..b9be307ce228 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23341,10 +23341,6 @@ in modules // {
 
   wxPython = self.wxPython30;
 
-  wxPython28 = callPackage ../development/python-modules/wxPython/2.8.nix {
-    wxGTK = pkgs.wxGTK28;
-  };
-
   wxPython30 = callPackage ../development/python-modules/wxPython/3.0.nix {
     wxGTK = pkgs.wxGTK30;
   };
