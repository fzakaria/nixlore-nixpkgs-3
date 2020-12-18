From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtPrepareTool qmake function fails to locate perl scripts
Date: Fri, 18 Dec 2020 12:44:59 +0000
Message-ID: <76080.c748065597@nixpkgs.nixlore.dev>
In-Reply-To: <76080@nixpkgs.nixlore.dev>
References: <76080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76080#issuecomment-748065597
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still important, just encountered this while trying to package something for Nixpkgs.

The project loads Qt's `mkspecs/features/qt_module_headers.prf`which attempts to find Qt's own syncqt.pl tool (`${qtbase.dev}/bin/syncqt.pl`) and errors out.

```
Project MESSAGE: -module UbuntuGestures -version 5.5.0 -outdir /build/source -builddir /build/source /build/source
sh: -module: not found
Project ERROR: Failed to run: -module UbuntuGestures -version 5.5.0 -outdir /build/source -builddir /build/source /build/source
```
error location: https://github.com/qt/qtbase/blob/5.15.0/mkspecs/features/qt_module_headers.prf#L28

The intended output of this from a CI run:

```
Project MESSAGE: perl -w /usr/lib/qt5/bin/syncqt.pl -module UbuntuGestures -version 5.5.0 -outdir '/build/ubuntu-ui-toolkit-1.3.2192~0ubports1+0~20201106203828.18~1.gbp62f90d' /build/ubuntu-ui-toolkit-1.3.2192~0ubports1+0~20201106203828.18~1.gbp62f90d
```

Also worrying: The script's interpreter is set to `#!/usr/bin/env perl`, which doesn't seem to work while using nix-build. Testing `syncqt.pl` within `configurePhase` gives:

```
/nix/store/zbdjq217kqq86d5qnn8aiqpf200m6j98-stdenv-linux/setup: /nix/store/cixibhdl3dfmj65w17ip55m16m04gkhw-qtbase-5.15.0-dev/bin/syncqt.pl: /usr/bin/env: bad interpreter: No such file or directory
```
