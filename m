From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bitarray: 1.0.1 -> 1.1.0
Date: Sat, 30 Nov 2019 17:56:15 +0000
Message-ID: <74544.r324902174@nixpkgs.nixlore.dev>
In-Reply-To: <74544@nixpkgs.nixlore.dev>
References: <74544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74544#pullrequestreview-324902174
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in glasgow
```
[nix-shell:/home/jon/.cache/nix-review/pr-74544]$ ./results/glasgow/bin/glasgow --help
Traceback (most recent call last):
  File "/nix/store/126jy61w7a9fa7fc5bvanz0y49p6ws5j-python3.7-glasgow-unstable-2019-10-16/bin/.glasgow-wrapped", line 6, in <module>
    from glasgow.cli import main
  File "/nix/store/9jzv4x5cvpdb7l0qxkq173vnvlmvsdl3-python3.8-glasgow-unstable-2019-10-16/lib/python3.8/site-packages/glasgow/cli.py", line 22, in <module>
    from .target.hardware import GlasgowHardwareTarget
  File "/nix/store/9jzv4x5cvpdb7l0qxkq173vnvlmvsdl3-python3.8-glasgow-unstable-2019-10-16/lib/python3.8/site-packages/glasgow/target/hardware.py", line 7, in <module>
    from nmigen.compat import *
  File "/nix/store/03x279yl3m9dmym1qd52fm0nwvcb16ni-python3.8-nmigen-unstable-2019-10-17/lib/python3.8/site-packages/nmigen/compat/__init__.py", line 8, in <module>
    from .sim import *
  File "/nix/store/03x279yl3m9dmym1qd52fm0nwvcb16ni-python3.8-nmigen-unstable-2019-10-17/lib/python3.8/site-packages/nmigen/compat/sim/__init__.py", line 5, in <module>
    from ...back.pysim import *
  File "/nix/store/03x279yl3m9dmym1qd52fm0nwvcb16ni-python3.8-nmigen-unstable-2019-10-17/lib/python3.8/site-packages/nmigen/back/pysim.py", line 5, in <module>
    from bitarray import bitarray
  File "/nix/store/hzmva1bjldkgjiqdxjnmpdvp5m77r8pm-python3.8-bitarray-1.1.0/lib/python3.8/site-packages/bitarray/__init__.py", line 11, in <module>
    from bitarray._bitarray import _bitarray, bitdiff, bits2bytes, _sysinfo
ModuleNotFoundError: No module named 'bitarray._bitarray'
```
although the import is from within bit array itself, so... that's not good
