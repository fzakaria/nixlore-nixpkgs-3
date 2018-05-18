From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust-bindgen: wrap with cc-wrapper to provide location of headers
Date: Fri, 18 May 2018 23:41:05 +0000
Message-ID: <40746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40746
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`bindgen` uses the raw `libclang` and therefore cannot find any header. This makes it nearly unusable.

This commit wraps bindgen to provide the correct include flags. Reimplementing `cc-wrapper `would be
hard and error prone, so I tried to reuse `cc-wrapper`. The result is ugly but I think it will be more robust
against changes in `cc-wrapper`.

The idea is to make bindgen a fake clang and wrap it with cc-wrapper. Since bindgen has its own
set of flags, we wrap it to remove those extra flags, pass the pure clang flags to cc-wrapper, and
then readd the bindgen-specific flags.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40746
base-commit: 13d55dd65afcd4c30b59ef7f07cf79c7db8734cf
