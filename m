From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module "cupsex" is missing - HPLIP printing doesn't work.
Date: Sun, 11 Dec 2016 19:31:19 +0000
Message-ID: <21084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21084
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

the HP printing system `hplip` can't be used - everytime a `hp-*` method is invoked, I receive an `module named cupsext` error.

### Steps to reproduce
```
$ nix-env -i '(.*hplip*|.*cups.*)'
replacing old ‘hplip-3.16.5’
replacing old ‘cups-2.1.4’
replacing old ‘libgnomecups-0.2.3’
replacing old ‘python2.7-pycups-1.9.73’
replacing old ‘python3.5-pycups-1.9.73’
replacing old ‘apcupsd-3.14.14’
replacing old ‘brgenml1cupswrapper-3.1.0-1’
replacing old ‘cups-bjnp-1.2.2’
replacing old ‘cups-filters-1.11.1’
replacing old ‘cups-gutenprint-binary-5.0.1’
replacing old ‘cups-pk-helper-0.2.5’
installing ‘apcupsd-3.14.14’
installing ‘brgenml1cupswrapper-3.1.0-1’
installing ‘cups-2.1.4’
installing ‘cups-bjnp-1.2.2’
installing ‘cups-filters-1.11.1’
installing ‘cups-gutenprint-binary-5.0.1’
installing ‘cups-pk-helper-0.2.5’
installing ‘hplip-3.16.5’
installing ‘libgnomecups-0.2.3’
installing ‘python2.7-pycups-1.9.73’
installing ‘python3.5-pycups-1.9.73’
building path(s) ‘/nix/store/33hsh6yqswi5dlsya42jqk724mslpb7x-user-environment’
created 2642 symlinks in user environment
$ hp-print
Traceback (most recent call last):
  File "/nix/store/pbk0vcaz2p4p8q9cdj3y9q32dk5h2cif-hplip-3.16.5/share/hplip/print.py", line 36, in <module>
    from base import utils, device, tui, module
  File "/nix/store/pbk0vcaz2p4p8q9cdj3y9q32dk5h2cif-hplip-3.16.5/share/hplip/base/device.py", line 42, in <module>
    from . import status
  File "/nix/store/pbk0vcaz2p4p8q9cdj3y9q32dk5h2cif-hplip-3.16.5/share/hplip/base/status.py", line 33, in <module>
    import cupsext
ImportError: No module named cupsext
$ hp-check
warning: CUPSEXT could not be loaded. Please check HPLIP installation.
```
## Technical details

* System: NixOS: `16.09`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version:  `"16.09.1038.a6728e1"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21084
