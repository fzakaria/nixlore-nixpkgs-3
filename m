From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xmlsec: add library path to lt_dladdsearchdir
Date: Wed, 11 Sep 2019 08:57:21 +0000
Message-ID: <68488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68488
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When linking to `libxmlsec`, the linking binary/library has to ensure that the `xmlsec` `$out/lib` directory is in the `LD_LIBRARY_PATH`, to esure `libxmlsec` can find and load the crypto libraries. `xmlsec1` uses `wrapProgram` for this, but when an intermediate library is linking `libxmlsec`, it has no control over the `LD_LIBRARY_PATH` (like [python-xmlsec](https://github.com/NixOS/nixpkgs/compare/master...B4dM4n:python-xmlsec) ).

Adding `$out/lib` to `lt_dladdsearchdir` during library initialization works around `LD_LIBRARY_PATH` and ensures the crypto libraries can always be found.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68488
base-commit: 5c582f35c163e5674bc1fe83099e2e95ef2bee9d
