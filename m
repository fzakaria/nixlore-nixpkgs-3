From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable blocked by failing inkscape on darwin
Date: Tue, 21 Apr 2020 20:30:37 +0000
Message-ID: <85713.c617398205@nixpkgs.nixlore.dev>
In-Reply-To: <85713@nixpkgs.nixlore.dev>
References: <85713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85713#issuecomment-617398205
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears numpy is failing on darwin https://hydra.nixos.org/build/116949583.

I believe this one is before #85636 was merged.

The new failure is:
```
Original error was: dlopen(/nix/store/b1b1g8vq6ij23pcyi6k2ik1p9pfszrmv-python3.7-numpy-1.18.1/lib/python3.7/site-packages/numpy/core/_multiarray_umath.cpython-37m-darwin.so, 2): Library not loaded: liblapacke.dylib
  Referenced from: /nix/store/b1b1g8vq6ij23pcyi6k2ik1p9pfszrmv-python3.7-numpy-1.18.1/lib/python3.7/site-packages/numpy/core/_multiarray_umath.cpython-37m-darwin.so
  Reason: image not found

builder for '/nix/store/hzqbrirlqj6yicf0al4j9g7ryc24ralb-python3.7-numpy-1.18.1.drv' failed with exit code 1
```

cc @matthewbauer
