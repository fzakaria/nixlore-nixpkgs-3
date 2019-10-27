From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sndio: fix build on darwin
Date: Sun, 27 Oct 2019 16:49:23 +0000
Message-ID: <72033.c546712715@nixpkgs.nixlore.dev>
In-Reply-To: <72033@nixpkgs.nixlore.dev>
References: <72033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72033#issuecomment-546712715
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macos 10.13:
```
builder for '/nix/store/1q8jx8qvhxbnympyzshhbqf3xxd4cncb-python3.7-mpv-0.3.9.drv' failed with exit code 1; last 10 log lines:
  running install tests
  Traceback (most recent call last):
    File "<string>", line 1, in <module>
    File "/private/tmp/nix-build-python3.7-mpv-0.3.9.drv-0/source/mpv.py", line 46, in <module>
      backend = CDLL(sofile)
    File "/nix/store/jn8dic1klsd1d550wb682ssnq9wsffg5-python3-3.7.5/lib/python3.7/ctypes/__init__.py", line 364, in __init__
      self._handle = _dlopen(self._name, mode)
  OSError: dlopen(/nix/store/yk4m9qgxqx6qy6263fcaazisrdls2ki8-mpv-0.30.0/lib/libmpv.dylib, 6): Library not loaded: libsndio.7.0.dylib
    Referenced from: /nix/store/yk4m9qgxqx6qy6263fcaazisrdls2ki8-mpv-0.30.0/lib/libmpv.dylib
    Reason: image not found
builder for '/nix/store/3w4q15d3xqfg8rffna1m8wiqdw8lsbk8-python3.8-mpv-0.3.9.drv' failed with exit code 1; last 10 log lines:
  running install tests
  Traceback (most recent call last):
    File "<string>", line 1, in <module>
    File "/private/tmp/nix-build-python3.8-mpv-0.3.9.drv-0/source/mpv.py", line 46, in <module>
      backend = CDLL(sofile)
    File "/nix/store/n72fdnrhg2p348z2z2c94ncxx0vm4wdm-python3-3.8.0/lib/python3.8/ctypes/__init__.py", line 369, in __init__
      self._handle = _dlopen(self._name, mode)
  OSError: dlopen(/nix/store/yk4m9qgxqx6qy6263fcaazisrdls2ki8-mpv-0.30.0/lib/libmpv.dylib, 6): Library not loaded: libsndio.7.0.dylib
    Referenced from: /nix/store/yk4m9qgxqx6qy6263fcaazisrdls2ki8-mpv-0.30.0/lib/libmpv.dylib
    Reason: image not found
cannot build derivation '/nix/store/5rs2ac1ak84kpna4fhwivbb27ks4y86m-env.drv': 2 dependencies couldn't be built
[6 built (2 failed), 57 copied (209.0 MiB), 48.5 MiB DL]
error: build of '/nix/store/5rs2ac1ak84kpna4fhwivbb27ks4y86m-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72033
2 package failed to build:
python37Packages.mpv python38Packages.mpv

4 package were build:
curseradio mpc-qt mpv sndio
```
(though of course those failed builds weren't even _attempting_ to build before, so this is at least an improvement)
