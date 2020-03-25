From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRustCrate: don't sort link flags
Date: Wed, 25 Mar 2020 21:41:23 +0000
Message-ID: <83379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83379
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linkage order is significant and sorting can result in link errors.

This was tested (and the corresponding issue was discovered) by building nix-du with crate2nix.

nix-review reports only one compilation failure which seems unrelated (it's not a linker error)
```
builder for '/nix/store/ap83imyisrrq33caq1l86hf6ldsxbfy3-rust_url-1.6.0.drv' failed with exit code 1; last 10 log lines:
      |      -- lifetime `'a` defined here
  260 |     fn as_mut_string(&mut self) -> &mut String { &mut self.url.serialization }
  261 |     fn finish(self) -> &'a mut ::Url { self.url }
      |                                        ^^^^^^^^ - here, drop of `self` needs exclusive access to `*self.url`, because the type `UrlQuery<'_>` implements the `Drop` trait
      |                                        |
      |                                        returning this value requires that `*self.url` is borrowed for `'a`
  
  error: aborting due to previous error
  
  For more information about this error, try `rustc --explain E0713`.
cannot build derivation '/nix/store/xklj28hy7fx8rhrdx8dqyyzqg7g323hf-rust_serde_urlencoded-0.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zl4qhhdm4ndwgjjdlh5x9fcgdz7yvx8z-rust_reqwest-0.9.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dnywhrwcwjisfs16ns49sk23naq8wvnz-rust_cargo-download-0.1.2.drv': 3 dependencies couldn't be built
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83379
base-commit: ce1695ace7787af537189384acd025cf160e2832
