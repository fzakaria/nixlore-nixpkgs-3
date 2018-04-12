From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/83] python.pkgs.wxPython30: init at 4.0.1
Date: Thu, 12 Apr 2018 15:55:35 +0000
Message-ID: <38858.patch.76539d19fac1@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/76539d19fac1a2f094fc33406c90b484e6b799b9
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use by default for GTK3.
---
 .../python-modules/wxPython/4.0.nix           | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 10 +++-
 2 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/wxPython/4.0.nix

diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
new file mode 100644
index 000000000000..7344260908f1
--- /dev/null
+++ b/pkgs/development/python-modules/wxPython/4.0.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, buildPythonPackage, fetchPypi, python, pkgconfig
+, six, sip, waf, doxygen
+, wxGTK, wxmac, darwin
+}:
+
+buildPythonPackage rec {
+  pname = "wxPython";
+  version = "4.0.1";
+
+  doCheck = false;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0467fmh5p73y1gys22npqqlygpz3yivxrbar6889p2rnfldarwpq";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs =
+    if stdenv.isDarwin
+    then [ wxmac darwin.apple_sdk.frameworks.Cocoa ]
+    else [ wxGTK wxGTK.gtk ];
+  propagatedBuildInputs = [ six ];
+
+  NIX_LDFLAGS = lib.optionals (!stdenv.isDarwin) ([ "-lX11" ] ++ (if wxGTK.withGtk2 then [ "-lgdk-x11-2.0" ] else [ "-lgtk-3" "-lgdk-3" ]));
+
+  SIP = "${sip}/bin/sip";
+  DOXYGEN = "${doxygen}/bin/doxygen";
+
+  buildFlags = [ "--release" "--use_syswx" "--no_magic" ] ++ lib.optional (!stdenv.isDarwin) (if wxGTK.withGtk2 then "--gtk2" else "--gtk3");
+
+  buildPhase = ''
+    ${python.interpreter} build.py build $buildFlags --jobs=$NIX_BUILD_CORES
+    ${python.interpreter} setup.py bdist_wheel --skip-build
+  '';
+
+  passthru = {
+    wxGTK = if stdenv.isDarwin then wxmac else wxGTK;
+  };
+
+  meta = with stdenv.lib; {
+    description = "A wxWidgets GUI toolkit for Python";
+    homepage = https://www.wxpython.org/;
+    license = wxGTK.meta.license;
+    platforms = platforms.unix;
+    broken = !wxGTK.unicode || !wxGTK.withWebKit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3043138fe5d..32e31412c83a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15094,7 +15094,7 @@ EOF
 
   wxPython = self.wxPython_gtk3;
   wxPython_gtk2 = self.wxPython30_gtk2;
-  wxPython_gtk3 = self.wxPython30_gtk3;
+  wxPython_gtk3 = self.wxPython40_gtk3;
   wxPython30 = self.wxPython30_gtk3;
 
   wxPython30_gtk3 = callPackage ../development/python-modules/wxPython/3.0.nix {
@@ -15105,6 +15105,14 @@ EOF
     wxGTK = pkgs.wxGTK30_2;
   };
 
+  wxPython40_gtk3 = callPackage ../development/python-modules/wxPython/4.0.nix {
+    wxGTK = pkgs.wxGTK30_3;
+  };
+
+  wxPython40_gtk2 = self.wxPython40_gtk3.override {
+    wxGTK = pkgs.wxGTK30_2;
+  };
+
   xcaplib = buildPythonPackage rec {
     pname = "python-xcaplib";
     name = "${pname}-${version}";
