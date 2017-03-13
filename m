From: "ftpronk" <ftpronk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fatal error: 'os/availability.h' file not found #include <os/availability.h>
Date: Mon, 13 Mar 2017 19:28:55 +0000
Message-ID: <23859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23859
X-GitHub-Login: ftpronk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to compile VTK 6.3.0 using nix. During compilation I encounter the error:
```
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFAvailability.h:21:10: fatal error: 'os/availability.h' file not found
#include <os/availability.h>
```
The full error message is:

>  [53%] Building CXX object Rendering/OpenGL/CMakeFiles/vtkRenderingOpenGL.dir/vtkCocoaRenderWindowInteractor.mm.o
In file included from /Users/ftpronk/packages/VTK-6.3.0/Rendering/OpenGL/vtkCocoaRenderWindowInteractor.mm:16:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h:6:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:43:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFBase.h:18:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFAvailability.h:21:10: fatal error: 'os/availability.h' file not found
#include <os/availability.h>

### Steps to reproduce
1. My `default.nix` used for the nix-shell environment is:
```
with import <nixpkgs> {};
stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  buildInputs = [
    bash-completion
    clang_39
    cmakeCurses
    gnumake42
    llvm_39
    llvmPackages.stdenv
    python27Full
    python27Packages.matplotlib
    python27Packages.numba
    python27Packages.numpy
    python27Packages.parsedatetime
    python27Packages.pip
    python27Packages.ipython
    qt4
    ];
}
```
2. Download/Unpack VTK 6.3.0
3. Make a `build` directory, enter,  copy `default.nix`, run `nix-shell .`
3. Run `ccmake ../`, and enable the following options:
    * CMAKE_BUILD_TYPE : Release
    * VTK_Group_Qt : ON
    * VTK_PYTHON_VERSION : 2
    * VTK_QT_VERSION : 4
    * VTK_RENDERING_BACKEND : OpenGL
    * VTK_USE_SYSTEM_FREETYPE : ON
4. Build with `make`

## Technical details

* System: Mac OS X 10.11.6, El Capitan
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "17.09pre102933.26625c9"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23859
