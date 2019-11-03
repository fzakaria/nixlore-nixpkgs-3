From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] digimend drivers for graphics tablets
Date: Sun, 03 Nov 2019 11:04:45 +0000
Message-ID: <72698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72698
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds the [digimend drivers](https://digimend.github.io/) for Huion/etc. graphics tablets.  These are only kernel modules; the userspace part uses the same `xsetwacom` tool and X11 drivers as wacom tablets.

The upstream kernel already contains an `hid-uclogic` module which supports some tablets.  The digimend drivers contain an updated version of this module.  The original module is overriden via a configuration file in `/etc/depmod.d`.  To support this override, I had to add an extra argument to our `depmod` invocation so that it searches for configuration files in `$out/etc/depmod.d`.

Tested with a Huion HS610.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72698
base-commit: 88e69097fa12e1d197225287f882886f3d62b988
