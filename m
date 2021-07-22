From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mu editor
Date: Thu, 22 Jul 2021 18:35:53 +0000
Message-ID: <73975.c885143728@nixpkgs.nixlore.dev>
In-Reply-To: <73975@nixpkgs.nixlore.dev>
References: <73975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73975#issuecomment-885143728
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased the work so far on current `master`: https://github.com/NixOS/nixpkgs/compare/master...das-g:0f7f9a5a8

And I've tried to get it up-to-date and closer to build: https://github.com/NixOS/nixpkgs/compare/das-g:0f7f9a5a8...das-g:249dbb06
(I haven't yet squashed related commits, so that one can still see what I tried.)

Now
```bash
nix-build . -A python3Packages.pyqtchart
```
fails with
```
configure.py: error: '/nix/store/f3lvc2x6m0pb8606q3pzzzw5f96sys3a-python3.9-PyQt5-5.15.4/share/sip/PyQt5' is not a directory
```
full output
```
these derivations will be built:
  /nix/store/z9wd3ywv1168dvvcqqxmyikgdlhqy9xy-python3.9-PyQtChart-5.15.4.drv
building '/nix/store/z9wd3ywv1168dvvcqqxmyikgdlhqy9xy-python3.9-PyQtChart-5.15.4.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
qmakePrePhase
qtPreHook
unpacking sources
unpacking source archive /nix/store/ikz9p78qrr7dg15nazanpswxj5x1k9n6-PyQtChart-5.15.4.tar.gz
source root is PyQtChart-5.15.4
setting SOURCE_DATE_EPOCH to timestamp 1614938607 of file PyQtChart-5.15.4/PKG-INFO
patching sources
configuring
Usage: python configure.py [options]

configure.py: error: '/nix/store/f3lvc2x6m0pb8606q3pzzzw5f96sys3a-python3.9-PyQt5-5.15.4/share/sip/PyQt5' is not a directory
builder for '/nix/store/z9wd3ywv1168dvvcqqxmyikgdlhqy9xy-python3.9-PyQtChart-5.15.4.drv' failed with exit code 2
error: build of '/nix/store/z9wd3ywv1168dvvcqqxmyikgdlhqy9xy-python3.9-PyQtChart-5.15.4.drv' failed
```
I guess this is due to https://github.com/NixOS/nixpkgs/blob/249dbb068af1525ef32e3534e03ab98966b43d73/pkgs/development/python-modules/pyqtchart/default.nix#L40, but as I'm not the original author of that line and have no clue about Qt and packaging its libs, I'm kinda lost here. Can someone provide some guidance? (@david-sawatzke, who authored that line, maybe?)
