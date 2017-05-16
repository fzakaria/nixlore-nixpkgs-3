From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: restart doesn't work
Date: Tue, 16 May 2017 15:37:10 +0000
Message-ID: <25832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25832
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I restart `qutebrowser` through its command `:restart`. It is closed successfully but does not start again.

### Steps to reproduce
Start `qutebrowser`:
```sh
[17:58] igor@nixos-pc ~ $ qutebrowser 
17:59:33 INFO: Run :adblock-update to get adblock lists.
```
Then restart it through `:restart` in GUI. I receive this in the terminal:
```sh
Traceback (most recent call last):
  File "/nix/store/ngfvnb22lh72z8prslmfdd2aiis5z08p-python3-3.5.3/lib/python3.5/runpy.py", line 193, in _run_module_as_main
    "__main__", mod_spec)
  File "/nix/store/ngfvnb22lh72z8prslmfdd2aiis5z08p-python3-3.5.3/lib/python3.5/runpy.py", line 85, in _run_code
    exec(code, run_globals)
  File "/nix/store/2xrbf5qbkgpgb1c9bq8mw4hxxr03wki6-qutebrowser-0.10.1/lib/python3.5/site-packages/qutebrowser/__main__.py", line 25, in <module>
    import qutebrowser.qutebrowser
  File "/nix/store/2xrbf5qbkgpgb1c9bq8mw4hxxr03wki6-qutebrowser-0.10.1/lib/python3.5/site-packages/qutebrowser/qutebrowser.py", line 26, in <module>
    from qutebrowser.utils import log
  File "/nix/store/2xrbf5qbkgpgb1c9bq8mw4hxxr03wki6-qutebrowser-0.10.1/lib/python3.5/site-packages/qutebrowser/utils/log.py", line 34, in <module>
    from PyQt5 import QtCore
ImportError: No module named 'PyQt5'
```
But if I follow the same steps in `nix-shell`:
```sh
[18:00] igor@nixos-pc ~ $ nix-shell -p qutebrowser --run qutebrowser
18:25:42 INFO: Run :adblock-update to get adblock lists.
18:25:47 INFO: Run :adblock-update to get adblock lists.
```
all is fine.

## Technical details

* System: `17.09pre107265.0afb6d789c (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.9`
* Nixpkgs version: `"17.09pre107265.0afb6d789c"`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25832
