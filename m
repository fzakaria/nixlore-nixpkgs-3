From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt59.qtwebengine: failing build on master/unstable
Date: Sat, 02 Nov 2019 04:26:28 +0000
Message-ID: <72384.c549009468@nixpkgs.nixlore.dev>
In-Reply-To: <72384@nixpkgs.nixlore.dev>
References: <72384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72384#issuecomment-549009468
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce:
```
❯ nix-build '<nixos>' -A qt59.qtwebengine                                                                                                                                                                                                 ~
warning: 'https://standard.cachix.org' does not appear to be a binary cache
these derivations will be built:
  /nix/store/95ankvcb1nvfnby7njqb2xcsyrc85ajd-qtwebengine-5.9.7.drv
building '/nix/store/95ankvcb1nvfnby7njqb2xcsyrc85ajd-qtwebengine-5.9.7.drv'...
qmakePrePhase
unpacking sources
unpacking source archive /nix/store/ssm1zfxzwj2safw9rss05rm35cb19f6p-qtwebengine-opensource-src-5.9.7.tar.xz
source root is qtwebengine-opensource-src-5.9.7
setting SOURCE_DATE_EPOCH to timestamp 1539871177 of file qtwebengine-opensource-src-5.9.7/include/QtWebEngineWidgets/qtwebenginewidgetsversion.h
patching sources
applying patch /nix/store/gxrdmfr2lpwm4zd72xwgisbchzylsfw9-qtwebengine-no-build-skip.patch
patching file qtwebengine.pro
Hunk #1 succeeded at 12 (offset 7 lines).
applying patch /nix/store/v43m6ldid8561n9q5zxa5rw97jhb6d35-fix-build-with-pulseaudio-13.0.patch
patching file src/core/config/linux.pri
Hunk #1 FAILED at 162.
1 out of 1 hunk FAILED -- saving rejects to file src/core/config/linux.pri.rej
builder for '/nix/store/95ankvcb1nvfnby7njqb2xcsyrc85ajd-qtwebengine-5.9.7.drv' failed with exit code 1
error: build of '/nix/store/95ankvcb1nvfnby7njqb2xcsyrc85ajd-qtwebengine-5.9.7.drv' failed
```
