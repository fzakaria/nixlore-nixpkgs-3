From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lice: exception on startup
Date: Wed, 11 Dec 2019 17:19:26 +0000
Message-ID: <75521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75521
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

`lice` fails to run, doesn't find `pkg_resources`.

**To Reproduce**
```
> nix run nixpkgs.lice -c lice
[1 copied (0.3 MiB), 0.0 MiB DL]
Traceback (most recent call last):
  File "/nix/store/jrvln64pbjbwn9cbw13fzjrmckhnckrb-python3.7-lice-0.4/bin/.lice-wrapped", line 11, in <module>
    sys.exit(main())
  File "/nix/store/jrvln64pbjbwn9cbw13fzjrmckhnckrb-python3.7-lice-0.4/lib/python3.7/site-packages/lice/__init__.py", line 5, in main
    from lice.core import main
  File "/nix/store/jrvln64pbjbwn9cbw13fzjrmckhnckrb-python3.7-lice-0.4/lib/python3.7/site-packages/lice/core.py", line 1, in <module>
    from pkg_resources import (resource_stream, resource_listdir)
ModuleNotFoundError: No module named 'pkg_resources'
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.88, NixOS, 19.09.1549.45ea6092203 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"home-manager, nixos-19.09.1549.45ea6092203, nixos-unstable-20.03pre204199.3140fa89c51, nixpkgs-19.09.1549.45ea6092203"`
 - channels(addy): `"home-manager, nixos-19.09.1549.45ea6092203, nixos-unstable-20.03pre204199.3140fa89c51, nixpkgs-19.09"`
 - nixpkgs: `/home/addy/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: lice
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75521
