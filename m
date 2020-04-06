From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bash-completion: 2.9 -> 2.10
Date: Mon, 06 Apr 2020 15:37:58 +0000
Message-ID: <84485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84485
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Getting pytest 5.4 to work step-by-step.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)

  ```
  /nix/store/armxwrdc3q6sxiy1by5jaiq47snl54na-bash-completion-2.9      988616
  /nix/store/lprn1plgvxkzzvmmv1yvic8q433ah0dl-bash-completion-2.10    1001576
   ```
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Also, I tested whether this works with `unset BASH_COMPLETION_VERSINFO; . result/etc/profile.d/bash_completion.sh` in nix-shell. I'm pretty sure I could have done it in a smarter way, but at the very least, it has shown that unzip supports files with `aab` extension which was introduced in 2.10 (see https://github.com/scop/bash-completion/blob/master/CHANGES).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84485
base-commit: b4a6714571724b1bdc99a6cbfdb9c45608ba1bf1
