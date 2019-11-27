From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mesa-demos: init at 8.4.0
Date: Wed, 27 Nov 2019 07:05:59 +0000
Message-ID: <74310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74310
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`mesa-demos` is a superset of the existing `glxinfo` package; `glxinfo` bypasses the upstream build system and manually compiles a small number of binaries. There are many other useful utilities in `mesa-demos`: I wanted `eglinfo` and `es2gears_wayland`, for example. There are also perhaps many useless ones (the total is 316). So I decided to package them all with the upstream package name and leave `glxinfo` as is. I would be open to other suggestions regarding what we should do with `glxinfo`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @abbradar (maintainer of `glxinfo`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74310
base-commit: 1b5df99e7aefbeb7e0566bf819f502908399488c
