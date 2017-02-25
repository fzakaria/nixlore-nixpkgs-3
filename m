From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages: use makeExtensible
Date: Sat, 25 Feb 2017 22:47:26 +0000
Message-ID: <23192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23192
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This changes the Haskell packages infra to use `makeExtensible`. This is an improvement over the existing overrides mechanism because:

* The existing way isn't consistent with the rest of nixpkgs (the `override` fn taking a `overrides` attr is unique to the haskell packages: `.override { overrides = self: super: { ... }; }`)
* `override` doesn't compose as expected -- that is, in the following incantation, the second `override` drops the changes made in the first `override`: `(ghc.override { ... }).override { ... }`
* Using `makeExtensible` moves us toward a common way to approach the `self: super:` style overrides (`override` has, historically, meant overriding the *inputs* into a drv's expression, whereas `.extends` is intended for OOP-ish overriding of package sets)

@peti if this looks good to you, I'll update the docs before we merge.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @ryantrinkle

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23192
base-commit: 0d31a76813532a5a1a1d83b0f92c283206783f00
