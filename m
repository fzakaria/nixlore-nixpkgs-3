From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipython lacks readline & colours support
Date: Sat, 03 Oct 2015 00:05:36 +0000
Message-ID: <10190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10190
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing this happened during 4.0 / jupyter upgrade. Running `ipython` (from `pythonPackages.ipython`) gives:

```
$ /nix/store/hims3s84qgr9dnmvwr021yd9r7wr7620-python2.7-ipython-4.0.0/bin/ipython
WARNING: Readline services not available or not loaded.
WARNING: The auto-indent feature requires the readline library
Python 2.7.10 (default, Jan 01 1970, 00:00:01) 
Type "copyright", "credits" or "license" for more information.

IPython 4.0.0 -- An enhanced Interactive Python.
?         -> Introduction and overview of IPython's features.
%quickref -> Quick reference.
help      -> Python's own help system.
object?   -> Details about 'object', use 'object??' for extra details.

>>> 
```

Tab completion / readline doesn't work, and the prompt has no colours any more (I don't know whether this is due to `readline` missing or a separate issue).

/cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10190
