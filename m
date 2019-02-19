From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita python bindings
Date: Tue, 19 Feb 2019 23:43:59 +0000
Message-ID: <56042.c465358445@nixpkgs.nixlore.dev>
In-Reply-To: <56042@nixpkgs.nixlore.dev>
References: <56042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56042#issuecomment-465358445
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well I don't exactly know what is happening here,
to build the python binding, it requires ```pyqt5``` and ```sip```. So when 
```
 ++ (with python3.pkgs; [ pyqt5  sip ])
```
are added to the buildInputs, cmake finds all the dependencies correctly; however, at around 98% the compilation fails due to not finding some sip bindings.

```
sip: Unable to find file "QtCore/QtCoremod.sip"
make[2]: *** [plugins/extensions/pykrita/sip/CMakeFiles/python_module_PyKrita_krita.dir/build.make:96: plugins/extensions/pykrita/sip/krita/sipkritapart0.cpp] Error 1
make[2]: *** Deleting file 'plugins/extensions/pykrita/sip/krita/sipkritapart0.cpp'
make[1]: *** [CMakeFiles/Makefile2:26964: plugins/extensions/pykrita/sip/CMakeFiles/python_module_PyKrita_krita.dir/all] Error 2

```

 Alternatively, if 
```
 (python3.withPackages(ps: with ps; [sip pyqt5]))
```
is added to the buildInputs, everything works fine as intended. But the python interpreter overwrite the python interpreter in the nix-env, so that doesn't  seem to be the right fix.
