From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix zshrc ordering
Date: Wed, 11 Jan 2017 21:02:37 +0000
Message-ID: <21814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21814
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Options in `programs.zsh` as set before loading the configuration, as opposed to after.

###### Motivation for this change

I've just been bitten by this. I was attempting to load some completion script in `interactiveShellInit` but it silently failed because completion was being activated *after*.
I believe my change to be more sensible ; NixOS does his magic, and then it's up to the user to add his stuff if he wished to.

###### Things done

See diff.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21814
base-commit: 4488203d0c01671ef2b73e858c316865953bb3c0
