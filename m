From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system-config-printer can't find urllib3
Date: Fri, 20 Oct 2017 02:57:01 +0000
Message-ID: <30596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30596
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have system-config-printer installed via home-manager yet when I try to launch it, I get
```~
Traceback (most recent call last):
  File "/nix/store/n98kgmh96iljgr4dw9x9r1qpnclvnlwh-system-config-printer-1.5.9/share/system-config-printer/system-config-printer.py", line 77, in <module>
    import cupshelpers
  File "/nix/store/n98kgmh96iljgr4dw9x9r1qpnclvnlwh-system-config-printer-1.5.9/lib/python3.6/site-packages/cupshelpers/__init__.py", line 60, in <module>
    from . import openprinting
  File "/nix/store/n98kgmh96iljgr4dw9x9r1qpnclvnlwh-system-config-printer-1.5.9/lib/python3.6/site-packages/cupshelpers/openprinting.py", line 22, in <module>
    import requests, urllib.request, urllib.parse, urllib.error, platform, threading, tempfile, traceback
  File "/nix/store/vj59nc1fbpxkf8br1jzaa42vslki5wcw-python3.6-requests-2.18.4/lib/python3.6/site-packages/requests/__init__.py", line 43, in <module>
    import urllib3
ModuleNotFoundError: No module named 'urllib3'
```
though requests appear in the package
```
  pythonPath = with pythonPackages;
    [ pycups pycurl dbus-python pygobject3 requests pycairo pysmbc ];
```
## Technical details
nixos-version=18.03.git.3999ff9 (Impala)
nix version: nix-env (Nix) 1.11.15
Nixpkgs version: "18.03.git.8bed062ba0"
sandboxing disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30596
