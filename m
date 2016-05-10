From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wxPython: use buildPythonPackage
Date: Tue, 10 May 2016 18:28:56 +0000
Message-ID: <15362.c218247677@nixpkgs.nixlore.dev>
In-Reply-To: <15362@nixpkgs.nixlore.dev>
References: <15362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15362#issuecomment-218247677
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wxPython30` works just like before. And `wxpython28` gives
```
wrapping `/nix/store/zbl20prds56bv2yfg9992x2575vi2fn3-python2.7-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/tools/Editra/Editra.pyw'...
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/zbl20prds56bv2yfg9992x2575vi2fn3-python2.7-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/__init__.py", line 45, in <module>
    from wx._core import *
  File "/nix/store/zbl20prds56bv2yfg9992x2575vi2fn3-python2.7-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx/_core.py", line 4, in <module>
    import _core_
ImportError: libgobject-2.0.so.0: cannot open shared object file: No such file or directory
```
At least now it happens already during installation of the package, and not only during runtime.
