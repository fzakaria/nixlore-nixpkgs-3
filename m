From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pysolfc: 2.6.4 -> 2.8.0
Date: Mon, 09 Mar 2020 22:28:52 +0000
Message-ID: <82183.c596809679@nixpkgs.nixlore.dev>
In-Reply-To: <82183@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183#issuecomment-596809679
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this!

Any reason tkinter was removed as a dependency? It doesn't appear to be optional.
```
[kier@saelli:~/checkouts/nixpkgs]$ result/bin/pysol.py 
Traceback (most recent call last):
  File "/nix/store/ad0mvpbv4rjm9ygbazixphqvid6a2kps-PySolFC-2.8.0/bin/.pysol.py-wrapped", line 29, in <module>
    init()
  File "/nix/store/ad0mvpbv4rjm9ygbazixphqvid6a2kps-PySolFC-2.8.0/lib/python3.7/site-packages/pysollib/init.py", line 101, in init
    from six.moves import tkinter
  File "/nix/store/f2p4y8awg8px77wj2p8x5v8cv4sr7rgw-python3.7-six-1.14.0/lib/python3.7/site-packages/six.py", line 92, in __get__
    result = self._resolve()
  File "/nix/store/f2p4y8awg8px77wj2p8x5v8cv4sr7rgw-python3.7-six-1.14.0/lib/python3.7/site-packages/six.py", line 115, in _resolve
    return _import_module(self.mod)
  File "/nix/store/f2p4y8awg8px77wj2p8x5v8cv4sr7rgw-python3.7-six-1.14.0/lib/python3.7/site-packages/six.py", line 82, in _import_module
    __import__(name)
  File "/nix/store/qvpsgs0sl3sh3knm5b1ya49x5zlf9v6j-python3-3.7.6/lib/python3.7/tkinter/__init__.py", line 36, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
ModuleNotFoundError: No module named '_tkinter'
```
