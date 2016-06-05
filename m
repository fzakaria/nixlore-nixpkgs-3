From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Matplotlib - TkAgg backend not available
Date: Sun, 05 Jun 2016 11:25:26 +0000
Message-ID: <15993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15993
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While going through the [scikit-learn](http://scikit-learn.org/) documentation I came about a [Python script](http://scikit-learn.org/stable/auto_examples/applications/svm_gui.html#example-applications-svm-gui-py) that explicitly requires matplotlib with the TkAgg backend. I tried to generate a nix-shell with matplotlib and tcl/tk and tkinter. However, the script does not execute and instead I get the following error message:
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/qg48n5n2bc3v83zn2252izwxc1kx2ac4-python-2.7.11-env/lib/python2.7/site-packages/matplotlib/backends/backend_tkagg.py", line 13, in <module>
    import matplotlib.backends.tkagg as tkagg
  File "/nix/store/qg48n5n2bc3v83zn2252izwxc1kx2ac4-python-2.7.11-env/lib/python2.7/site-packages/matplotlib/backends/tkagg.py", line 9, in <module>
    from matplotlib.backends import _tkagg
ImportError: cannot import name _tkagg
```
### Steps to reproduce

In a simplified form:
- Start nix-shell:
```
$ nix-shell -p 'with import <nixpkgs> {}; pythonFull.buildEnv.override { extraLibs = with pythonPackages; [ matplotlib tcl tk tkinter ]; }'
```
- Start Python:
```
$ python
```
- Try to import matplotlib, configure the backend, and import parts of Tk:
```
>>> import matplotlib as mpl
>>> mpl.use("TkAgg")
>>> from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg
```
- Observe the following error message:
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/qg48n5n2bc3v83zn2252izwxc1kx2ac4-python-2.7.11-env/lib/python2.7/site-packages/matplotlib/backends/backend_tkagg.py", line 13, in <module>
    import matplotlib.backends.tkagg as tkagg
  File "/nix/store/qg48n5n2bc3v83zn2252izwxc1kx2ac4-python-2.7.11-env/lib/python2.7/site-packages/matplotlib/backends/tkagg.py", line 9, in <module>
    from matplotlib.backends import _tkagg
ImportError: cannot import name _tkagg
```
## Technical details
- System: NixPkgs on openSuse 13.2 (Harlequin) (x86_64)
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: "16.09pre83147.df89584"
- Matplotlib Maintainer: @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15993
