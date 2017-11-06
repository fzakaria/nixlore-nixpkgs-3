From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.5.0 -> 27.6.0
Date: Mon, 06 Nov 2017 18:38:00 +0000
Message-ID: <31319.c342243483@nixpkgs.nixlore.dev>
In-Reply-To: <31319@nixpkgs.nixlore.dev>
References: <31319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31319#issuecomment-342243483
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. :)

I just tested it and it builds properly
```shell
$ nix-shell -p nox --run "nox-review pr 31319"
[...]
stripping (with flags -S) in /nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/lib  /nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/bin
patching script interpreter paths in /nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0
/nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/lib/palemoon-devel-27.6.0/sdk/bin/typelib.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/q8f04fmkqannjw16p25mg2c2s13fkb95-python-2.7.14/bin/python"
/nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/lib/palemoon-devel-27.6.0/sdk/bin/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4sp0sc2wxas7213x59smrwhliqmhc5yk-bash-4.4-p12/bin/sh"
/nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/lib/palemoon-devel-27.6.0/sdk/bin/xpt.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/q8f04fmkqannjw16p25mg2c2s13fkb95-python-2.7.14/bin/python"
/nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/lib/palemoon-devel-27.6.0/sdk/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/4sp0sc2wxas7213x59smrwhliqmhc5yk-bash-4.4-p12/bin/sh"
/nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/lib/palemoon-devel-27.6.0/sdk/bin/xpidl.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/q8f04fmkqannjw16p25mg2c2s13fkb95-python-2.7.14/bin/python"
/nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/lib/palemoon-devel-27.6.0/sdk/bin/header.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/q8f04fmkqannjw16p25mg2c2s13fkb95-python-2.7.14/bin/python"
/nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/lib/palemoon-27.6.0/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/4sp0sc2wxas7213x59smrwhliqmhc5yk-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-palemoon-27.6.0.drv-0 in /nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0...
/nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0
Result in /run/user/1000/nox-review-0mlumjkc
total 0
lrwxrwxrwx 1 renaud users 59  6 nov.  19:27 result -> /nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0

$ /nix/store/1kaf8gakw6yhs9bdif196ay31c2zalwz-palemoon-27.6.0/bin/palemoon --version
Moonchild Productions Pale Moon 27.6.0
```

LGTM!
