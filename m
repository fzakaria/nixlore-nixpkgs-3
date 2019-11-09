From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] groff: Fix cross-compilation
Date: Sat, 09 Nov 2019 03:08:56 +0000
Message-ID: <73088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73088
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup the patch from 4f3c8178b8e5eef920c31b030cd89591deb2417d so it
applies to the current groff.

The patch was removed, but cross-compilation not validated, in #70500.

###### Motivation for this change

Quite obviously, to fix cross-compilation of groff!
```
/nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin/bash: ar: command not found
make[1]: *** [Makefile:5896: libdriver.a] Error 127
make[1]: Leaving directory '/build/groff-1.22.4'
make: *** [Makefile:5600: all] Error 2
builder for '/nix/store/0mjqs0y4af5fnhy1cb4bnh1b1spxnvk8-groff-1.22.4-aarch64-unknown-linux-gnu.drv' failed with exit code 2
error: build of '/nix/store/0mjqs0y4af5fnhy1cb4bnh1b1spxnvk8-groff-1.22.4-aarch64-unknown-linux-gnu.drv' on 'ssh://samuel@duffman' failed: builder for '/nix/store/0mjqs0y4af5fnhy1cb4bnh1b1spxnvk8-groff-1.22.4-aarch64-unknown-linux-gnu.drv' failed with exit code 2
builder for '/nix/store/0mjqs0y4af5fnhy1cb4bnh1b1spxnvk8-groff-1.22.4-aarch64-unknown-linux-gnu.drv' failed with exit code 1
error: build of '/nix/store/0mjqs0y4af5fnhy1cb4bnh1b1spxnvk8-groff-1.22.4-aarch64-unknown-linux-gnu.drv' failed
```
###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - ✔️ NixOS
   - ❌ macOS
   - ❌ other Linux distributions
- ❌ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ❌ Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- ❌ Tested execution of all binary files (usually in `./result/bin/`)
- ❌ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Ensured that relevant documentation is up to date
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @tilpner

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73088
base-commit: 5132cc822a768ce389ea7dc7d3a016647a356bd2
