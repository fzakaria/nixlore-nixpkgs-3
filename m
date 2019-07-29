From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Mon, 29 Jul 2019 18:05:36 +0000
Message-ID: <64047.c516100572@nixpkgs.nixlore.dev>
In-Reply-To: <64047@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-516100572
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: see also: https://github.com/wxWidgets/Phoenix/pull/1135/files for test thingy usage example

WIP, has tests at least running:
```nix
{ openglSupport ? true

, lib
, stdenv

, buildPythonPackage
, fetchPypi
, python
, pyopengl

, wxGTK
, cairo
, pango

#nativeBuildInputs
, which
, doxygen
, pkgconfig

#buildInputs
, libjpeg
, libtiff
, SDL
, gst-plugins-base
, libnotify
, freeglut
, xorg
, ncurses
, requests
, libpng
, gstreamer
, libX11
, pathlib2

#checkInputs #TODO clean
, numpy
, pytest, pytest_xdist, pytest-timeout
, sphinx
, xvfb_run
}@args:

let
  pname = "wxPython";
  version = "4.0.6";
in

buildPythonPackage rec {
  inherit pname version;

  src = fetchPypi {
    inherit pname version;
    sha256 = "35cc8ae9dd5246e2c9861bb796026bbcb9fb083e4d49650f776622171ecdab37";
    };

  checkInputs = [ xvfb_run sphinx numpy pytest pytest_xdist pytest-timeout ];
  disabledTests = [
    "access_Tests"  #TODO because not implemented yet and automatically fails
    "test_lib_agw_piectrlMethods"  #TODO because hangs the build and timeout skips the rest of tests
    ];
  checkPhase = ''
    runHook preCheck
    xvfb-run -s '-screen 0 800x600x24' \
      ${python.pythonForBuild.interpreter} build.py test --verbose --pytest_timeout=60 \
         --extra_pytest="-k 'not ( ${lib.concatStringsSep " or " disabledTests} )'"
    runHook postCheck
    '';

  nativeBuildInputs = [ pkgconfig which doxygen wxGTK ];

  buildInputs = [
    libjpeg libtiff SDL
    gst-plugins-base libnotify freeglut xorg.libSM ncurses
    requests libpng gstreamer libX11
    pathlib2
    (wxGTK.gtk)
    ] ++ (lib.optional openglSupport pyopengl);

  hardeningDisable = [ "format" ];
  
  DOXYGEN = "${doxygen}/bin/doxygen";

  preConfigure = lib.optionalString (!stdenv.isDarwin) ''
    substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
      --replace 'cairoLib = None' 'cairoLib = ctypes.CDLL("${cairo}/lib/libcairo.so")'
    substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
      --replace '_dlls = dict()' '_dlls = {k: ctypes.CDLL(v) for k, v in [
        ("gdk",        "${wxGTK.gtk}/lib/libgtk-x11-2.0.so"),
        ("pangocairo", "${pango.out}/lib/libpangocairo-1.0.so"), #TODO does this need to refer to .out
        ("appsvc",     None)
        ]}'
    '';

  prePatch = ''
    substituteInPlace build.py \
      --replace "os.environ['PYTHONPATH'] = phoenixDir()" "os.environ['PYTHONPATH'] = os.environ['PYTHONPATH'] + ':' + phoenixDir()"
    '';

  buildPhase = ''
    python build.py -v --use_syswx dox etg --nodoc sip build_py
    '';

  installPhase = ''
    ${python.interpreter} setup.py install --skip-build --prefix=$out #TODO this uses python.interpreter but the above does not?
    wrapPythonPrograms
    '';

  passthru = { inherit args; };

  meta = {
    description = "Cross platform GUI toolkit for Python, Phoenix version";
    homepage = http://wxpython.org/;
    license = lib.licenses.wxWindows;
    };

  }

```
