From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fast-cli: init at 1.0.0 (WIP)
Date: Fri, 14 Jul 2017 05:40:18 +0000
Message-ID: <27375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27375
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds the [fast-cli](https://github.com/sindresorhus/fast-cli) package, but not working at the moment.

I added `fast-cli` to `node-packages-v6.json`, then called `./generate.sh` and then tried to build it using `nix-build -A nodePackages.fast-cli`. The error stems from the phantomjs-prebuilt dependency which already *sounds* troublesome for nix. The full build output is [here](https://gist.github.com/Infinisil/a1a90de543b0a39d2ebcfa01b346b906). I tried adding phantomjs manually to the dependencies with no luck, same output. My node/js knowledge is by far insufficient to have any idea of what is going wrong, that's why I'm opening this issue/PR.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27375
base-commit: 9ee892cac74acf3ded98cf56f195778949c1f714
