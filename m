From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pass: refactor extension packaging
Date: Wed, 18 Apr 2018 19:51:18 +0000
Message-ID: <39121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39121
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It was pointed out in a [`pass-otp` PR](https://github.com/NixOS/nixpkgs/pull/36308#issuecomment-380070642) that the `pass-otp` derivation doesn't actually work, because it's not included in the `pass` environment. For context, `pass` requires extension scripts to live in `${pass}/lib/password-store/extensions`, and those scripts can have external dependencies of their own.

I looked at adding `pass-otp` to the existing `pass` derivation but it was looking a bit nasty to hack in there, as the derivation built a set of extensions unconditionally and included them in the `pass` output.

So I refactored the derivation to clean up some things:

- Build a `pass-extensions-env` environment and link that output to `${pass}/lib/password-store/extensions/`.
- Split extension derivations into `extensions/*.nix`, which can include their own dependencies independently of the generic `pass` derivation.
- Add a `pass.withExtensions` passthru function which builds `pass` with a configurable extensions environment, as in
```nix
pass.withExtensions (ext: with ext; [ pass-otp pass-tomb pass-import pass-update ])
```
- Add a top-level `passExtensions` attribute to facilitate discovering extensions.
- Support the `pass-otp` attribute and the `tombPluginSupport ? false` argument for backwards-compatibility.
- Fix `pass-import`, as it doesn't work currently without a `python.withPackages` python environment.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39121
base-commit: c68dc2212e22899de52d470198c74abd51935dab
