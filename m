From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system-config-printer fails to start
Date: Thu, 14 Dec 2017 14:44:41 +0000
Message-ID: <32666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32666
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
system-config-printer
Traceback (most recent call last):
  File "/nix/store/zg9fxfb9zaqm9fbvwi4gi1h3q23dcaql-system-config-printer-1.5.9/share/system-config-printer/system-config-printer.py", line 77, in <module>
    import cupshelpers
  File "/nix/store/zg9fxfb9zaqm9fbvwi4gi1h3q23dcaql-system-config-printer-1.5.9/lib/python3.6/site-packages/cupshelpers/__init__.py", line 60, in <module>
    from . import openprinting
  File "/nix/store/zg9fxfb9zaqm9fbvwi4gi1h3q23dcaql-system-config-printer-1.5.9/lib/python3.6/site-packages/cupshelpers/openprinting.py", line 22, in <module>
    import requests, urllib.request, urllib.parse, urllib.error, platform, threading, tempfile, traceback
  File "/nix/store/0dhdwl0jr4ghick8nhfpyyvqq2x7djrf-python3.6-requests-2.18.4/lib/python3.6/site-packages/requests/__init__.py", line 43, in <module>
    import urllib3
ModuleNotFoundError: No module named 'urllib3'
```
### Steps to reproduce
run system-config-printer

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.39cd40f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32666
