From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tkinter doesn't work with Python
Date: Thu, 09 Jan 2014 20:37:44 +0000
Message-ID: <1479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1479
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install `pythonFull`.
```
$ python
>>> import Tkinter
>>> import tkMessageBox
>>> tkMessageBox.showinfo("Say Hello", "Hello World")
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/29jj9jsxx0fqr0sspjh5562y72jc60nb-python-2.7.5-wrapper/lib/python2.7/lib-tk/tkMessageBox.py", line 83, in showinfo
    return _show(title, message, INFO, OK, **options)
  File "/nix/store/29jj9jsxx0fqr0sspjh5562y72jc60nb-python-2.7.5-wrapper/lib/python2.7/lib-tk/tkMessageBox.py", line 72, in _show
    res = Message(**options).show()
  File "/nix/store/29jj9jsxx0fqr0sspjh5562y72jc60nb-python-2.7.5-wrapper/lib/python2.7/lib-tk/tkCommonDialog.py", line 44, in show
    w = Frame(self.master)
  File "/nix/store/29jj9jsxx0fqr0sspjh5562y72jc60nb-python-2.7.5-wrapper/lib/python2.7/lib-tk/Tkinter.py", line 2515, in __init__
    Widget.__init__(self, master, 'frame', cnf, {}, extra)
  File "/nix/store/29jj9jsxx0fqr0sspjh5562y72jc60nb-python-2.7.5-wrapper/lib/python2.7/lib-tk/Tkinter.py", line 2027, in __init__
    BaseWidget._setup(self, master, cnf)
  File "/nix/store/29jj9jsxx0fqr0sspjh5562y72jc60nb-python-2.7.5-wrapper/lib/python2.7/lib-tk/Tkinter.py", line 2002, in _setup
    _default_root = Tk()
  File "/nix/store/29jj9jsxx0fqr0sspjh5562y72jc60nb-python-2.7.5-wrapper/lib/python2.7/lib-tk/Tkinter.py", line 1745, in __init__
    self.tk = _tkinter.create(screenName, baseName, className, interactive, wantobjects, useTk, sync, use)
_tkinter.TclError: Can't find a usable tk.tcl in the following directories: 
    /nix/store/wm0k963g8hnlwsg5w5ym9ahgj64m63jn-tcl-8.5.7/lib/tcl8.5/tk8.5 /nix/store/wm0k963g8hnlwsg5w5ym9ahgj64m63jn-tcl-8.5.7/lib/tk8.5 /nix/store/cdbjvijpdzsjl7zc267j59jkgrrmc4sc-python-2.7.5/lib/tk8.5 /nix/store/lib/tk8.5 /nix/store/cdbjvijpdzsjl7zc267j59jkgrrmc4sc-python-2.7.5/library



This probably means that tk wasn't installed properly.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1479
