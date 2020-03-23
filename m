From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Build octave on macos
Date: Mon, 23 Mar 2020 06:42:10 +0000
Message-ID: <83185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83185
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
bash-3.2$ nix-env -i octave
installing 'octave-5.1.0'
error: Package ‘qt-4.8.7’ in /nix/store/gfnyc1cd18agalcdvcia0w58kvggpqxq-nixpkgs-19.09pre185562.00ef72610c8/nixpkgs/pkgs/development/libraries/qt-4.x/4.8/default.nix:230 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
I followed the suggestions here:
https://savannah.gnu.org/bugs/?53627

and also what is done for homebrew:
https://github.com/Homebrew/homebrew-core/blob/master/Formula/octave.rb#L92

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83185
base-commit: 3c4c703368637f6440f554c97357d2a265d72d90
