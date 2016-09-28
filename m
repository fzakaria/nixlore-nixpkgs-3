From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Wed, 28 Sep 2016 20:25:28 +0000
Message-ID: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

29caa185a7e4aaa0d621a4f117f3e8f653261fda introduced a bug where when
using i3 and no desktopmanager, it would start xterm and not i3.

Example configuration:

```
services.xserver.displayManager.lightdm.enable = true;
services.xserver.windowManager.i3.enable = true;
```

when starting up you would get i3 sort of, but xterm would be started
as your user-session.

This was fixable by setting:

```
services.xserver.desktopManager.default = "none";
```

as well, but this was definitely a surprise which broke my system. I
don't think this regression was intentional, so here we are fixing it.

Note the default value of `desktopManager.default` is empty, and the example value is `none`. Not sure how those two are substantially different, so I think that justifies the change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19054
base-commit: 633fb08a9a8cad8c925175728756c8b958803419
