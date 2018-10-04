From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] khard: fixup zsh autocompletion
Date: Thu, 04 Oct 2018 06:38:22 +0000
Message-ID: <47854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47854
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I introduced an error in https://github.com/NixOS/nixpkgs/pull/46515:
```
/build/khard-0.12.2
install: target '/nix/store/f8awiqmsici77awywp64j3prr29ij9lk-python3.6-khard-0.12.2/share/zsh/site-functions/' is not a directory: No such file or directory
note: keeping build directory '/tmp/nix-build-python3.6-khard-0.12.2.drv-0'
```
`install -D` will create the folders until the last component excluded so I needed to add the filename for it to create the `site-functions/` folder.

I had tested it and clearly remembers completion working. I must have messed up somewhere sorry for the inconvenience.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47854
base-commit: 3f81cb1b278fc99932d46f6bc9b3ad8010fbfd36
