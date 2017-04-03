From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications fail due to xcb plugin mismatch
Date: Mon, 03 Apr 2017 19:36:48 +0000
Message-ID: <24256.c291250218@nixpkgs.nixlore.dev>
In-Reply-To: <24256@nixpkgs.nixlore.dev>
References: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-291250218
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with krita (installed via `nix-env`):
```
$ krita
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: minimal, offscreen, xcb.

Reinstalling the application may fix this problem.
Aborted
```
Installing it via `environment.systemPackages` does work.

`strace` shows the following:
```
open("/run/current-system/sw/lib/qt5/plugins/platforms", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 3
open("/nix/store/32s4bd5mficwpp6064s5rvkpvhzycbkn-qtbase-5.6.2/lib/qt5/plugins/platforms/libqxcb.so", O_RDONLY|O_CLOEXEC) = 3
open("/nix/store/96xragmk6ap2y988qpw50ck7qwfg511j-qtbase-5.7.1/lib/qt5/plugins/platforms/libqxcb.so", O_RDONLY|O_CLOEXEC) = 3
```
So it's opening two mismatching versions of libqxcb.so, where one is probably discovered via `/run/current-system/sw/lib/qt5/plugins/platforms`.
