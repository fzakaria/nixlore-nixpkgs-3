From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pygtk: cannot import gtk
Date: Tue, 17 Dec 2019 14:00:33 +0000
Message-ID: <75820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75820
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Python2 cannot "import gtk", although pygtk is installed.

It looks like the Python-GTK+2-modules are missing in pygtk.

Maybe this is like  #6607.

**To Reproduce**
```
$ nix-shell -p python2 -p gtk2 -p python27Packages.pygtk 
$ python2
>>> import  pygtk
>>> pygtk.require("2.0")
>>> import gtk
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ImportError: No module named gtk
```
**Metadata**
 - system: `"x86_64-linux"`
 - channels(root): `"nixos-19.09.1529.808d3c6d123"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75820
