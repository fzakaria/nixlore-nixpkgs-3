From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attempting to add Darwin support for QGIS
Date: Tue, 30 Nov 2021 22:05:52 +0000
Message-ID: <71398.c983062227@nixpkgs.nixlore.dev>
In-Reply-To: <71398@nixpkgs.nixlore.dev>
References: <71398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71398#issuecomment-983062227
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix i'm poking at this issue a little bit -- because qscintilla-qt5 is currently failing on Darwin, I'm trying to see if I can get that to pass.

As is, darwin can't successfully generate any Makefiles or build with the current formula.

If I update the formula to pull the source for 2.13 (which drops qt4, so would ultimately require a little more moving of pieces around -- one option might be to create a qscintilla-qt4 legacy formula, kind of like sip_4, and then make plain qscintilla default to qt5+), it gets gets things mostly working again, but this requires a switch to pyproject.

With that switch (and removed logic for all the qt4 checks), it starts building from source and eventually fails with:

```
    clang++ -c -pipe -stdlib=libc++ -O2 -Wall -W -fPIC -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/3h4xj7lqg3ishyxnm8975x3jwprr2yqi-qtbase-5.12.10-dev/include/QtGui -isystem /nix/store/3h4xj7lqg3ishyxnm8975x3jwprr2yqi-qtbase-5.12.10-dev/include/QtCore -I. -I/nix/store/kqls0i7y4f743f3wph70xk5428kgl03l-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/0j8xa327wd83hygsr4f29vd0l8dnylis-apple-framework-AGL/Library/Frameworks/AGL.framework/Headers -I/nix/store/3h4xj7lqg3ishyxnm8975x3jwprr2yqi-qtbase-5.12.10-dev/mkspecs/macx-clang -o cfgtest_Qsci.o ../../pip-req-build-wfut140d/config-tests/cfgtest_Qsci.cpp
    clang++ -stdlib=libc++ -o Qsci.app/Contents/MacOS/Qsci cfgtest_Qsci.o   /nix/store/kap1cd48p9kzxbk60brv2p707l4516h1-qtbase-5.12.10/lib/libQt5Gui.dylib /nix/store/kap1cd48p9kzxbk60brv2p707l4516h1-qtbase-5.12.10/lib/libQt5Core.dylib -framework OpenGL -framework AGL
    /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmpv1eqk5f0/cfgtest_Qsci/Qsci.app/Contents/MacOS/Qsci /private/tmp/nix-build-python3.9-qscintilla-2.13.1.drv-0/tmpv1eqk5f0/cfgtest_Qsci/cfgtest_Qsci.out
    These bindings will be built: Qsci.
    Generating the Qsci bindings...
    _in_process.py: Unable to find file "QtCore/QtCoremod.sip"

    Preparing wheel metadata ... error
```

Any advice on how to get pyproject or the qscintilla builder to be able to correctly find the new location for QtCoremod.sip? Since the newer versions don't have `configure.py` anymore, I can't just replace in place like the current build process. This appears to come up from time to time in [Nix](https://github.com/NixOS/nixpkgs/issues/139548) and [elsewhere](https://github.com/veusz/veusz/issues/291), but I'm not sure what the right path would be here.
