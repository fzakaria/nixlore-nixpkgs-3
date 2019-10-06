From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5.{qtwebengine, qtwebkit}: fix -Wno-class-memaccess warning for clang
Date: Sun, 06 Oct 2019 22:41:34 +0000
Message-ID: <70544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70544
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~With a previous fix for log size issues due to GCC 8
a gcc specific `-W` flag was added that clang does
not gracefully ignore~~.

See comment https://github.com/NixOS/nixpkgs/pull/70544#issuecomment-538814414
This does not break the build, it just logs unneeded warnings and the breakage is somewhere else.

This was done in https://github.com/NixOS/nixpkgs/pull/68434 and https://github.com/NixOS/nixpkgs/pull/68869

We forgot to test this with clang and/or on darwin.

cc @worldofpeace

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70544
base-commit: 837cc0767dab585fed293445f9016592e5e07a54
