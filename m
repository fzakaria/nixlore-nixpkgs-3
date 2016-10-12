From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hplip broken on 16.09
Date: Wed, 12 Oct 2016 04:11:35 +0000
Message-ID: <19469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19469
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`hp-setup` returns error when run.
### Steps to reproduce

Run `hp-setup` from latest nixos-16.09
```
$ hp-setup
Traceback (most recent call last):
  File "/nix/store/byhr0cq87gflppackr7vxrxn8nhw0frs-hplip-3.16.5/share/hplip/setup.py", line 48, in <module>
    from base import device, utils, tui, models, module, services, os_utils
  File "/nix/store/byhr0cq87gflppackr7vxrxn8nhw0frs-hplip-3.16.5/share/hplip/base/device.py", line 42, in <module>
    from . import status
  File "/nix/store/byhr0cq87gflppackr7vxrxn8nhw0frs-hplip-3.16.5/share/hplip/base/status.py", line 33, in <module>
    import cupsext
ImportError: No module named cupsext
```
cc hplip maintainers @jgeerds @nckx
## Technical details
- System: NixOS 16.09 354fd3728952c229fee4f2924737c601d7ab4725

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19469
