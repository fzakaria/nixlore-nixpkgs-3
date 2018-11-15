From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cython: 0.28.5 -> 0.29
Date: Thu, 15 Nov 2018 22:26:08 +0000
Message-ID: <48838.c439212939@nixpkgs.nixlore.dev>
In-Reply-To: <48838@nixpkgs.nixlore.dev>
References: <48838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48838#issuecomment-439212939
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking into the reimport_from_subinterpreter test. Seems like there is some known issue with `PYTHONPATH` (https://github.com/cython/cython/pull/2674/), but applying that patch doesn't fix it. The error indicates that the subinterpreter cannot find the site module for some reason:
```
/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/bin/python3.7m -c "import subtest; subtest.run_sub()"
Fatal Python error: initsite: Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages/site.py", line 73, in <module>
    __boot()
  File "/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages/site.py", line 39, in __boot
    raise ImportError("Couldn't find the real 'site' module")
ImportError: Couldn't find the real 'site' module
```
That is with the upstream patch applied. Pythonpath includes `/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages`. Not sure what is going wrong there.

Full `PYTHONPATH` is:
```
/build/Cython-0.29/TEST_TMP/3/support/lib.linux-x86_64-3.7:/build/Cython-0.29:/nix/store/vnhyisw9d342c8acq4kllk0m88x7mi92-python3.7-Cython-0.29/lib/python3.7/site-packages:/nix/store/jays6mbk6v026vl37r1534311sby919q-python3.7-pkgconfig-1.4.0/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/bnws4qq4iwrq8cl0qbwy48ynamin9ivj-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages:/nix/store/8b7frbkap4gyymka04gq037h79l04541-python3.7-numpy-1.15.3/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages:/nix/store/jays6mbk6v026vl37r1534311sby919q-python3.7-pkgconfig-1.4.0/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/bnws4qq4iwrq8cl0qbwy48ynamin9ivj-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages:/nix/store/8b7frbkap4gyymka04gq037h79l04541-python3.7-numpy-1.15.3/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages:/nix/store/jays6mbk6v026vl37r1534311sby919q-python3.7-pkgconfig-1.4.0/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/bnws4qq4iwrq8cl0qbwy48ynamin9ivj-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages:/nix/store/8b7frbkap4gyymka04gq037h79l04541-python3.7-numpy-1.15.3/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages:/nix/store/jays6mbk6v026vl37r1534311sby919q-python3.7-pkgconfig-1.4.0/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/bnws4qq4iwrq8cl0qbwy48ynamin9ivj-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages:/nix/store/8b7frbkap4gyymka04gq037h79l04541-python3.7-numpy-1.15.3/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages:/nix/store/jays6mbk6v026vl37r1534311sby919q-python3.7-pkgconfig-1.4.0/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/sxfigrb467ck11ndssazmx5krdsi2mcb-python3.7-setuptools-40.4.3/lib/python3.7/site-packages:/nix/store/bnws4qq4iwrq8cl0qbwy48ynamin9ivj-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages:/nix/store/8b7frbkap4gyymka04gq037h79l04541-python3.7-numpy-1.15.3/lib/python3.7/site-packages:/nix/store/wrsslj1c8xn9r8pw168hdxls4mvmgf4x-python3-3.7.1/lib/python3.7/site-packages
```
