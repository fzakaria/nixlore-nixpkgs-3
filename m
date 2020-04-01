From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.vimPlugins.youcompleteme fails to start server
Date: Wed, 01 Apr 2020 13:07:00 +0000
Message-ID: <83977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83977
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ycmd seems to fail starting the 'server':

```
2020-04-01 14:02:06,299 - DEBUG - No global extra conf, not calling method YcmCorePreload
2020-04-01 14:02:06,300 - ERROR - ycm_core library not detected; you need to compile it by running the build.py script. See the documentation for more details.
Traceback (most recent call last):
  File "/home/chris/.config/nvim/plugged/YouCompleteMe/third_party/ycmd/ycmd/utils.py", line 480, in ImportAndCheckCore
    ycm_core = ImportCore()
  File "/home/chris/.config/nvim/plugged/YouCompleteMe/third_party/ycmd/ycmd/utils.py", line 471, in ImportCore
    import ycm_core as ycm_core
ModuleNotFoundError: No module named 'ycm_core'
```

**To Reproduce**
Steps to reproduce the behavior:
```
nix-env -iA nixos.vimPlugins.youcompleteme
```

Vim configured with:
```
Plug 'ycm-core/YouCompleteMe'
```

**Metadata**

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.102, NixOS, 19.09.2070.b9cb3b2fb2f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2070.b9cb3b2fb2f, unstable-20.03pre212770.cc1ae9f21b9"`
 - channels(chris): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83977
