From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tkinter problem on darwin
Date: Wed, 28 Oct 2015 11:55:53 +0000
Message-ID: <10667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10667
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get this problem on OS X 10.9.5 but not on NixOS.

code of guitest.py
```
#! /usr/bin/env nix-shell
#! nix-shell -i python -p python python27Packages.tkinter

import Tkinter

class simpleapp_tk(Tkinter.Tk):
    def __init__(self,parent):
        Tkinter.Tk.__init__(self,parent)
        self.parent = parent
        self.initialize()

    def initialize(self):
        pass

if __name__ == "__main__":
    app = simpleapp_tk(None)
    app.title('my application')
    app.mainloop()
```
```
Traceback (most recent call last):
  File "./guitest.py", line 16, in <module>
    app = simpleapp_tk(None)
  File "./guitest.py", line 8, in __init__
    Tkinter.Tk.__init__(self,parent)
  File "/nix/store/qp0d2fi7bqsb3vl1qpknc294klq4g9zp-python-2.7.10/lib/python2.7/lib-tk/Tkinter.py", line 1816, in __init__
    self._loadtk()
  File "/nix/store/qp0d2fi7bqsb3vl1qpknc294klq4g9zp-python-2.7.10/lib/python2.7/lib-tk/Tkinter.py", line 1832, in _loadtk
    % (_tkinter.TK_VERSION, tk_version)
RuntimeError: tk.h version (8.6) doesn't match libtk.a version (8.5)
```
same error with `#! nix-shell -i python3 -p python3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10667
