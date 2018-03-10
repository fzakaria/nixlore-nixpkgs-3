From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blackmagic: Revert to gcc6
Date: Sat, 10 Mar 2018 15:19:45 +0000
Message-ID: <36758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36758
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Blackmagic build on hydra failed because of gcc7's implicit-fallthrough test. Adding `-Wno-implicit-fallthrough` to `NIX_CFLAGS_COMPILE` does not work because that also gets passed to `gcc-arm-embedded`, which is still at version 6 and doen't know that option.

So I reverted the regular `gcc` to version 6. A better fix would be to use version 7 of `gcc-arm-embedded`, but that isn't packaged yet and I don't know enough about it to do it myself. Pinging @vinymeuh.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36758
base-commit: 504b91185826583f041108d9bfe9e91f7c9240b4
