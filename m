From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up labelImg
Date: Wed, 11 Apr 2018 03:28:05 +0000
Message-ID: <38716.c380315408@nixpkgs.nixlore.dev>
In-Reply-To: <38716@nixpkgs.nixlore.dev>
References: <38716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38716#issuecomment-380315408
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I got it working with Python 2 and Qt4:

```nix
{
  pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/49a0ecc49b491c1f1a6f329d3d4fc9cf559b18aa.tar.gz) {}
}:
  with pkgs;
  python2Packages.buildPythonApplication rec {
    name = "labelImg-${version}";
    version = "1.6.0";
    src = fetchurl {
      url = "https://github.com/tzutalin/labelImg/archive/v${version}.tar.gz";
      sha256 = "126kc4r7xm9170kh7snqsfkkc868m5bcnswrv7b4cq9ivlrdwbm4";
    };
    propagatedBuildInputs = with python2Packages; [
      pyqt4
      lxml
    ];
    preBuild = ''
      make qt4py2
    '';
  }
```

This has no problems with finding QT plugins. But if we switch to python3 we would need to use qt5. If we are using qt5, we need to use the `makeWrapper` or `wrapProgram` and use `--set QT_QPA_PLATFORM_PLUGIN_PATH ${qt5.qtbase.bin}/lib/qt-*/plugins/platforms`. However the normal `buildPythonApplication` already wraps the original program. Is there a way to hook into that wrapper, or is the correct way to wrap the wrapper?

Anyway since the `setup.py` doesn't work in Python3, it doesn't seem like `python3.buildPythonApplication` is relevant atm.

One thing I learned was that `postInstall` isn't run automatically with a custom `installPhase`.
