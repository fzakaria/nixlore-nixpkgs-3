From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager: leave thunderbolt rule alone, it's builtin
Date: Sun, 13 Jan 2019 23:31:13 +0000
Message-ID: <53905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53905
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As-is I'm seeing errors in log an invalid rule:
```
Jan 09 11:05:24 dtznix systemd-udevd[556]: Invalid rule /nix/store/fcqa36rd10d5rjcbv7xbwmzrvdi6wd90-udev-rules/90-nm-thunderbolt.rules:8: RUN{builtin}: '/nix/store/h6m6nj56v9q4jqhc8vqhqy27qzhkgprs-kmod-25/bin/kmod load thunderbolt-net' unknown
```
However with this change (using stock upstream version of this file),
the error is gone-- presumably `kmod` is how to specify the builtin?

Grep'ing (ripgrep anyway) for other uses of `builtin` in my system's
udev rules suggests there are no other instances where absolute path
is given and just the tool name in the handful of cases it IS used.
YMMV, of course.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53905
base-commit: 52d7d5efedd48d72e2d2abc919f1a14761ae98aa
