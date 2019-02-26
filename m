From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jazzy: 0.9.0 -> 0.9.5
Date: Tue, 26 Feb 2019 07:06:03 +0000
Message-ID: <56399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56399
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updates the `jazzy` package.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @peterromfeldhk

I had to update the `update` script. I did not make it match what we settled on with `cocoapods` because asking `bundler` to build and install all the packages was actually problematic (not only is it completely unnecessary but I ran into a problem with it depending on `sqlite`). So instead we just ask `bundler` to generate the lockfile and let `bundix` do its work and it works just fine. Next time `cocoapods` is updated we should probably update its `update` script again to match.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56399
base-commit: 01ad1729214c4bb3ef77551c3744dd0aa3f79181
