From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2019.01.02 -> 2019.01.10
Date: Thu, 10 Jan 2019 22:27:57 +0000
Message-ID: <53774.c453279570@nixpkgs.nixlore.dev>
In-Reply-To: <53774@nixpkgs.nixlore.dev>
References: <53774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53774#issuecomment-453279570
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ youtube-dl "https://media.ccc.de/v/35c3-9716-du_kannst_alles_hacken_du_darfst_dich_nur_nicht_erwischen_lassen"
Traceback (most recent call last):
  File "/nix/store/x76ipjbvdfrp1g6rid24c335mbnc31g2-python2.7-youtube-dl-2019.01.10/bin/.youtube-dl-wrapped", line 8, in <module>
    from youtube_dl import main
  File "/nix/store/r1jfcx31xrdy4yn5grrmbaqwqcwkskc5-python3.7-youtube-dl-2019.01.10/lib/python3.7/site-packages/youtube_dl/__init__.py", line 15, in <module>
    from .options import (
  File "/nix/store/r1jfcx31xrdy4yn5grrmbaqwqcwkskc5-python3.7-youtube-dl-2019.01.10/lib/python3.7/site-packages/youtube_dl/options.py", line 8, in <module>
    from .downloader.external import list_external_downloaders
  File "/nix/store/r1jfcx31xrdy4yn5grrmbaqwqcwkskc5-python3.7-youtube-dl-2019.01.10/lib/python3.7/site-packages/youtube_dl/downloader/__init__.py", line 5, in <module>
    from .hls import HlsFD
  File "/nix/store/r1jfcx31xrdy4yn5grrmbaqwqcwkskc5-python3.7-youtube-dl-2019.01.10/lib/python3.7/site-packages/youtube_dl/downloader/hls.py", line 6, in <module>
    from Crypto.Cipher import AES
  File "/nix/store/9b1db7pc3l1m2qxyr3g41s9x7kb6pnzc-python3.7-pycryptodome-3.7.0/lib/python3.7/site-packages/Crypto/Cipher/__init__.py", line 27, in <module>
    from Crypto.Cipher._mode_ecb import _create_ecb_cipher
  File "/nix/store/9b1db7pc3l1m2qxyr3g41s9x7kb6pnzc-python3.7-pycryptodome-3.7.0/lib/python3.7/site-packages/Crypto/Cipher/_mode_ecb.py", line 47, in <module>
    """
  File "/nix/store/9b1db7pc3l1m2qxyr3g41s9x7kb6pnzc-python3.7-pycryptodome-3.7.0/lib/python3.7/site-packages/Crypto/Util/_raw_api.py", line 289, in load_pycryptodome_raw_lib
    raise OSError("Cannot load native module '%s': %s" % (name, ", ".join(attempts)))
OSError: Cannot load native module 'Crypto.Cipher._raw_ecb': Trying '_raw_ecb.so': /nix/store/9b1db7pc3l1m2qxyr3g41s9x7kb6pnzc-python3.7-pycryptodome-3.7.0/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.so: cannot open shared object file: No such file or directory, Trying '_raw_ecbmodule.so': /nix/store/9b1db7pc3l1m2qxyr3g41s9x7kb6pnzc-python3.7-pycryptodome-3.7.0/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecbmodule.so: cannot open shared object file: No such file or directory
```
There seems to be some mixing up of Python 2.7 and 3.7.

EDIT: That seems to be me mixing the system version of youtube-dl with the new one. Wondering why that happens.
