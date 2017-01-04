From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mu: allow gtk-free builds
Date: Wed, 04 Jan 2017 21:30:42 +0000
Message-ID: <21658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21658
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `postInstall` step needs to be more careful to support successful
builds that do not produce `msg2pdf` and `mug` executables.

###### Motivation for this change

`mu` should not have `gtk3` and `webkit` as hard dependencies. Perhaps defining a `mu-no-gtk` variant in `all-packages.nix` is warranted, but this change at least lets you put,

```
mu = pkgs.mu.override {
      gtk3 = null;
      webkitgtk24x = null;
    };
```

in your `config.nix` to get things working again if you are on `darwin` or just don't want those extra components.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21658
base-commit: 40f9eb1f22f06dfb53fd8bb42146a71e12e4ca18
