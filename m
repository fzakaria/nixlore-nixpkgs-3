From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] iosevka: 1.4.3 -> 2.3.0
Date: Sat, 14 Sep 2019 20:20:03 +0000
Message-ID: <68820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68820
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integrate new Iosevka build system.
Add an extra arguments to add custom parameters (for example to map ligatures).

###### Motivation for this change
I want to build my Iosevka variant with version >=2.0.0.

###### Things done
This PR adds support for the new build system (makefile as been removed).
It basically convert config into a toml file (private-build-plans.toml) and build it via npm run build.
Only ttf font is built (as it was the only installed in version 1.4.3).

Optional parameters can be passed into 'parameters.toml' (example can be found in the Iosevka repository).

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @cstrahan @jfrankenau @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68820
base-commit: 57230c14e585189c9696d338a1cf8b594024721f
