From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] Add Go 1.13
Date: Thu, 05 Sep 2019 11:00:37 +0000
Message-ID: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upstream update
Seems like progress on #68101 stalled for now, meanwhile I already have a working Go 1.13 derivation, which I have been successfully using for ~1.5 working days~ ~2 weeks~ a while.

I did not use a function for skipping tests like @adisbladis suggested and implemented in https://github.com/adisbladis/nixpkgs/tree/go_1_13, IMO this is out of scope of this PR - consistency is more important here.
I think stylistic/organizational changes belong in #35381

~Packages still broken(there might be more):~
- ~deepin~

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @cstrahan @orivej @velovix @Mic92 @kalbasit

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68135
base-commit: 55ac8ffa43fa078929e24b33f4571321829ae9c3
