From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] roccat-tools fix wrong -DLIBDIR
Date: Sun, 14 Apr 2019 21:56:01 +0000
Message-ID: <59524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59524
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix wrong -DLIBDIR to include nix store path, and find the missing libs. without this, roccateventhandler doesn't detect devices properly ( and doesn't create device dbus methods ).
also replace \${out} on -DUDEVDIR with proper ${placeholder "out"}

tested these changes locally and fixed roccat-tools that weren't working with my roccat keyboard and mouse

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59524
base-commit: 8ab8ef89720a1b6be437167000d032732301bc68
