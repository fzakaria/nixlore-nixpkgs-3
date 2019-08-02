From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.jsonpickle: 1.1 -> 1.2
Date: Fri, 02 Aug 2019 21:50:41 +0000
Message-ID: <65820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65820
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Noticed it was out of date.

Enabled unit tests. Other tests are quite extensive to setup, such as numpy, bson, and others.

The one broken package in nix-review is being fixed here: https://github.com/NixOS/nixpkgs/pull/65823

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[45 built (1 failed), 414 copied (2601.3 MiB), 650.7 MiB DL]
error: build of '/nix/store/03wkq2jzydbb4dfb49q9887fb3xklr6v-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/65819
1 package failed to build:
python37Packages.nbval

41 package were build:
jupyter python37Packages.Nikola ...
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65820
base-commit: 5304191cd70e43a983a4c06d3b7bb2616e50d9eb
