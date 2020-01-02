From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Thu, 02 Jan 2020 19:24:44 +0000
Message-ID: <76742.c570314315@nixpkgs.nixlore.dev>
In-Reply-To: <76742@nixpkgs.nixlore.dev>
References: <76742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76742#issuecomment-570314315
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this PR onto `nixpkgs-unstable` (62ef779f2a5), and I run into a version conflict error with `importlib-metadata`
```
$ nix-env -f . -iA platformio
installing 'platformio'
these derivations will be built:
  /nix/store/1i2l5fjysj964c79d6cj5ijl7idis267-source.drv
  /nix/store/83zlg5mx6dm80d2hlx6zh1b3gihcdlaj-python3.7-tox-3.14.2.drv
  /nix/store/c7ngf2rim1wl5lszlyr7r14payzhxsdj-source.drv
  /nix/store/2p4wlsqp2gzz1nwkv0rbfrcc5k80081z-platformio-4.1.0.drv
  /nix/store/72gv5mcfxc07cm5ygav14z549486rlha-platformio-usr-target.drv
  /nix/store/g6js0kwc5m6bjw8f7hv8ypqxiwy2zzwg-python3.7-tox-3.14.2.drv
  /nix/store/b6m6z2kd0jl345ll40qwhza8zqikks6x-platformio-4.1.0.drv
  /nix/store/h7jmnxvmbw7agv4xlr0jh489jpw6ah3x-platformio-usr-multi.drv
  /nix/store/la4z7xawcz31d7hpm4pxxhvnjvfi5vcz-platformio-fhs.drv
  /nix/store/dqjnlvlwqsh0wyrp39r003wham4j18ar-platformio-init.drv
  /nix/store/kiscf14aingrhrc6s4lkbpnvyy0va2s9-platformio.drv
... trimmed output
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/tox-3.14.2/dist /build/tox-3.14.2
Processing ./tox-3.14.2-py2.py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement importlib-metadata<2,>=1.1.0; python_version < "3.8" (from tox==3.14.2) (from versions: none)
ERROR: No matching distribution found for importlib-metadata<2,>=1.1.0; python_version < "3.8" (from tox==3.14.2)
```
I found on pypi \[[1](https://pypi.org/project/importlib-metadata/#history)\], that `importlib-metadata` v1.3 is available, and nixpkgs remains on v0.23.  I'm not sure what changed in `nixpkgs-unstable` to enable the requirement for `importlib-metadata<2,>=1.1.0`

I ran into this same error with PR #75913 after syncing `nixpkgs-unstable` to commit 62ef779f2a5.  @Mic92 Do you run into this error also?

\[1\]: https://pypi.org/project/importlib-metadata/#history

*Update: this error did not appear when my `nixpkgs-unstable` was at commit d942688fc13. Attempting to bisect...*
