From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sshd: fixes validation for cross-compilation
Date: Sat, 08 Jun 2019 05:18:30 +0000
Message-ID: <62853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62853
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make cross-compilation work for `sd-image` without modifications in Nixpkgs.

This is the only bit which cannot be tackled through options or overlays.

~~I **do not like** the solution. Do not merge before one of our cross expert chimed in with another solution.~~

~~The issue here is that, AFAIUI, `cfgc.package` will not resolve to the right `nativeBuildInput`, though I do not understand why exactly. This is not as simple as testing with any other sshd, ideally you want to test with the one that will run the configuration. Thus, it needs to be the one configured in the option, but its cross-compiled cousin.~~

Using @yegortimoshenko's suggestion.

This was tested by building sd_image through cross-compilation.

###### Things done

- ☑️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ☑️ NixOS
   - 🔲 macOS
   - 🔲 other Linux distributions
- 🔲 Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- 🔲 Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- 🔲 Tested execution of all binary files (usually in `./result/bin/`)
- 🔲 Determined the impact on package closure size (by running `nix path-info -S` before and after)
- 🔲 Assured whether relevant documentation is up to date
- ☑️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @matthewbauer @Ericson2314 as cross-compilation experts

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62853
base-commit: 8c14a6f641b7f3baa57e55e784a0d8626325446b
