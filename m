From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kmymoney: 5.0.5 -> 5.0.7
Date: Mon, 21 Oct 2019 00:47:11 +0000
Message-ID: <71477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71477
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and mark as not broken anymore

see PR #69616 for the corresponding change on master

###### Motivation for this change

Make the package build again, and available again on NixOS 19.09. (It was building and available on NixOS 19.03. In #68361 for NixOS 19.09 it was marked as broken due to not building.)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
  - [x] Tested execution of `./result/bin/kmymoney`
    &rarr; works fine
  - [ ] Tested execution of `./result/bin/.kmymoney-wrapped`
    (no idea how to do that - running it naïvely results in an error: `qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

(There seem to be none for this package ...)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71477
base-commit: 80b42e630b23052d9525840a9742100a2ceaaa8f
