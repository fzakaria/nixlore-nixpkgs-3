From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spyder exec python processes which don't inherit the python path
Date: Fri, 11 Oct 2019 18:46:54 +0000
Message-ID: <70986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70986
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Spyder is unable to start IPython console because it cannot find the `spyder_kernel` module.

The exact error message is

```
/nix/store/...‑python3𔂭.7.4/bin/python3.7: Error while finding module specification for 'spyder_kernels.console' (ModuleNotFoundError: No module named 'spyder_kernels')
```

Digging into this reveals the issue is that the python module path for spyder3 is set by the injection of some python specific code at the start of it

```
import sys
import site
import functools
sys.argv[0] = '/nix/store/...-spyder-3.3.3/bin/spyder3'
functools.reduce(lambda k, p: site.addsitedir(p, k), [...big long list of paths...], site._init_pathinfo())
```

Paths set this way are not inherited by the python processes that the spyder3 program executes python process. Specifically, `strace -o log -ff -s 4096 spyder3` reveals

```
execve("/nix/store/...-python3-3.7.4/bin/python3.7", ["/nix/store/...-python3-3.7.4/bin/python3.7", "-m", "spyder_kernels.console", "-f", "/run/user/1000/jupyter/kernel-5a6e5c644048.json"], 0x4b2f4b0 /* 104 vars */) = 0
```

**To Reproduce**

```
$ nix run nixpkgs.spyder
$ spyder3
```

The IPython console window will come up with a bright red box with the error message

```
/nix/store/...‑python3𔂭.7.4/bin/python3.7: Error while finding module specification for 'spyder_kernels.console' (ModuleNotFoundError: No module named 'spyder_kernels')
```


**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.03.173408.bd6ba87381e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173408.bd6ba87381e, unstable-19.09pre182724.3674ff05ecd"`
 - channels(tyson): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70986
