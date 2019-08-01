From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] spidermonkey_{38,60}: fix cross compilation
Date: Thu, 01 Aug 2019 22:36:03 +0000
Message-ID: <65758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65758
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix cross compilation.

###### Things done

- I redid what was done in 65f2b0a2a32bb0d84f55ca7bb8c9a33e8ba28713 for `52`, but for `38` and `60`.
- For `38` I also set `--enable-posix-nspr-emulation`, as it would otherwise complain about a wrong NSPR version and that trick seemed to be successful in `60` anyway.

Also I removed some version bounds on `mediatomb` and `elinks` as I didn't manage to cross compile `spidermonkey_1_8_5`. These two packages still don't cross compile, but i guess this brings them one step further on doing so.

While working on this I figured that we probably don't need that many versions of `spidermonkey` or that one could at least remove some redundancy be creating a `generic.nix`. But I guess that should better be done in a separate PR.

#51134 can be closed btw.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @cillianderoiste @abbradar @Phreedom

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65758
base-commit: 4afe7a7bf333ea6aeb7cbeb080f5876c95e75670
