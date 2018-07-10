From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install pyside with nix on osx sierra
Date: Tue, 10 Jul 2018 15:44:01 +0000
Message-ID: <25619.c403870348@nixpkgs.nixlore.dev>
In-Reply-To: <25619@nixpkgs.nixlore.dev>
References: <25619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25619#issuecomment-403870348
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure the tools are being built, as Qt Designer can be found at `${qt4}/bin/Designer.app/Contents/MacOS/Designer` and successfully runs.

After changing `makeFlags` in `pkgs/development/python-modules/pyside/default.nix` to
```makeFlags = [ "QT_PLUGIN_PATH=${pysideShiboken}/lib/generatorrunner" "VERBOSE=1" ];```
I get the following log which includes the commands that `make` is running:

https://gist.github.com/Enzime/d24cc4910e0ddf02cba1fc43078b0e27

Of note is line 625, which has the command for compiling `plugins/customwidgets.cpp` the file where it fails to find `<QtDesigner/QtDesigner>`.

On this line you can find a clearly invalid path `-iframework /nix/store/nd412ggfppsh7zwdml221psjkzznvycf-qt-4.8.7/include/nix/store/nd412ggfppsh7zwdml221psjkzznvycf-qt-4.8.7/lib`.

After adding `cmakeFlags = [ "-DALTERNATIVE_QT_INCLUDE_DIR=${qt4}/lib/QtCore.framework" ];` to the `pyside/default.nix`, this leads to it correctly(?) generating `-iframework /nix/store/nd412ggfppsh7zwdml221psjkzznvycf-qt-4.8.7/lib` meaning that it now successfully finds `<QtDesigner/QtDesigner>` however the compilation fails later...

https://gist.github.com/Enzime/5a1e844358970533b8e11e1fbca1fc37
