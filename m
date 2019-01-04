From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ugtrain: init at 0.4.1
Date: Fri, 04 Jan 2019 15:26:55 +0000
Message-ID: <53407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53407
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding ugtrain. The `--enable-glib` option is on by default, but `--enable-multilib` is not, because I wasn't familiar with the idiom for including the linux-686 libs as  buildInputs. Here is what's printed by configure when they're expected and absent:
```
checking for PTHREAD_PRIO_INHERIT... yes
checking whether the C++ compiler accepts -m32... yes
checking whether the C++ compiler accepts -m64... yes
checking whether gcc -m32 works... no
configure: error: You need to install 32-bit C development libraries.
```
Does anybody have any hints, like another package derivation to look at?

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53407
base-commit: 2d2f10475138b7206572dc3ec288184df2be022e
