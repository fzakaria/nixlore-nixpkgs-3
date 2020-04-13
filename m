From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-multibase: init at 1.0.1
Date: Mon, 13 Apr 2020 11:30:44 +0000
Message-ID: <83276.c612862748@nixpkgs.nixlore.dev>
In-Reply-To: <83276@nixpkgs.nixlore.dev>
References: <83276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83276#issuecomment-612862748
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `py-multihash` requires python 3. But are you sure this requires python 3?

Hi @CMCDragonkai ,

There are test failures in `python2.7`.
It needs `zip_longest` which is not available in `python2.7`
So just to be on safer side, i had disabled this for `python2.7`
```
============================= test session starts ==============================
platform linux2 -- Python 2.7.17, pytest-4.6.8, py-1.8.1, pluggy-0.13.1
rootdir: /build/py-multibase-1.0.1
collected 0 items / 1 errors                                                   

==================================== ERRORS ====================================
___________________ ERROR collecting tests/test_multibase.py ___________________
ImportError while importing test module '/build/py-multibase-1.0.1/tests/test_multibase.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
tests/test_multibase.py:9: in <module>
    from multibase import encode, decode, is_encoded
multibase/__init__.py:9: in <module>
    from .multibase import encode, decode, get_codec, is_encoded, Encoding, ENCODINGS  # noqa: F401
multibase/multibase.py:4: in <module>
    from .converters import BaseStringConverter, Base16StringConverter, IdentityConverter, Base64StringConverter, \
multibase/converters.py:3: in <module>
    from itertools import zip_longest
E   ImportError: cannot import name zip_longest
!!!!!!!!!!!!!!!!!!! Interrupted: 1 errors during collection !!!!!!!!!!!!!!!!!!!!
=========================== 1 error in 0.10 seconds ============================
builder for '/nix/store/a8ic252x4d4s113gm04afqj52mi2dkqi-python2.7-py-multibase-1.0.1.drv' failed with exit code 2
error: build of '/nix/store/a8ic252x4d4s113gm04afqj52mi2dkqi-python2.7-py-multibase-1.0.1.drv' failed
                                                                          
```
