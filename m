From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boehmgc: add pkgsStatic override
Date: Sun, 04 Aug 2019 21:57:10 +0000
Message-ID: <65989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65989
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Add `enableShared` and `enableStatic` arguments for `boehmgc`, along with `configureFlags` additions overriding the default flags when those arguments are overridden.
- Remove the musl-dependent `--disable-static` option, as that is the default behavior.
- Building with `pkgsStatic` or `pkgsMusl` was failing to produce the `debug` output, so disable `separateDebugInfo` for musl hosts.
- Add an override to `pkgsStatic` which builds `boehmgc` with `enableShared` disabled and `enableStatic` enabled.

I haven't really tested any of this yet, because other packages in the dependency graph for my project do not build using `pkgsStatic`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65989
base-commit: f24e74d159f6f4fde57f0e56b7219e56f7942a11
