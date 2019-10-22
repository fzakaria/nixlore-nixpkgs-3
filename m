From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2019.10.16 -> 2019.10.22
Date: Tue, 22 Oct 2019 13:16:12 +0000
Message-ID: <71602.c544956622@nixpkgs.nixlore.dev>
In-Reply-To: <71602@nixpkgs.nixlore.dev>
References: <71602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71602#issuecomment-544956622
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running youtube-dl from the build results of nix-review leaves me with this error.
```pytb
[nix-shell:~/.cache/nix-review/pr-71602-2]$ youtube-dl 
Traceback (most recent call last):
  File "/nix/store/mnr7ix39r93m1bw75dkzz0naa72chz0v-python3.7-youtube-dl-2019.10.22/bin/.youtube-dl-wrapped", line 7, in <module>
    from youtube_dl import main
  File "/nix/store/v8xb6ldqq128yafpv2m6j8xdx2dmpq5v-python3.8-youtube-dl-2019.10.22/lib/python3.8/site-packages/youtube_dl/__init__.py", line 15, in <module>
    from .options import (
  File "/nix/store/v8xb6ldqq128yafpv2m6j8xdx2dmpq5v-python3.8-youtube-dl-2019.10.22/lib/python3.8/site-packages/youtube_dl/options.py", line 8, in <module>
    from .downloader.external import list_external_downloaders
  File "/nix/store/v8xb6ldqq128yafpv2m6j8xdx2dmpq5v-python3.8-youtube-dl-2019.10.22/lib/python3.8/site-packages/youtube_dl/downloader/__init__.py", line 5, in <module>
    from .hls import HlsFD
  File "/nix/store/v8xb6ldqq128yafpv2m6j8xdx2dmpq5v-python3.8-youtube-dl-2019.10.22/lib/python3.8/site-packages/youtube_dl/downloader/hls.py", line 6, in <module>
    from Crypto.Cipher import AES
  File "/nix/store/knl6l75h1agddyixkjvnkmp89fkniq4g-python3.8-pycryptodome-3.7.3/lib/python3.8/site-packages/Crypto/Cipher/__init__.py", line 27, in <module>
    from Crypto.Cipher._mode_ecb import _create_ecb_cipher
  File "/nix/store/knl6l75h1agddyixkjvnkmp89fkniq4g-python3.8-pycryptodome-3.7.3/lib/python3.8/site-packages/Crypto/Cipher/_mode_ecb.py", line 47, in <module>
    """
  File "/nix/store/knl6l75h1agddyixkjvnkmp89fkniq4g-python3.8-pycryptodome-3.7.3/lib/python3.8/site-packages/Crypto/Util/_raw_api.py", line 299, in load_pycryptodome_raw_lib
    raise OSError("Cannot load native module '%s': %s" % (name, ", ".join(attempts)))
OSError: Cannot load native module 'Crypto.Cipher._raw_ecb': Trying '_raw_ecb.cpython-37m-x86_64-linux-gnu.so': /nix/store/knl6l75h1agddyixkjvnkmp89fkniq4g-python3.8-pycryptodome-3.7.3/lib/python3.8/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-37m-x86_64-linux-gnu.so: cannot open shared object file: No such file or directory, Trying '_raw_ecb.abi3.so': /nix/store/knl6l75h1agddyixkjvnkmp89fkniq4g-python3.8-pycryptodome-3.7.3/lib/python3.8/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so: cannot open shared object file: No such file or directory, Trying '_raw_ecb.so': /nix/store/knl6l75h1agddyixkjvnkmp89fkniq4g-python3.8-pycryptodome-3.7.3/lib/python3.8/site-packages/Crypto/Util/../Cipher/_raw_ecb.so: cannot open shared object file: No such file or directory
```
