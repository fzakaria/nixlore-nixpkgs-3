From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: kernel: Add kernels with rt patchset
Date: Wed, 10 Apr 2019 14:10:28 +0000
Message-ID: <59268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59268
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds kernels with the "realtime" patchset.

###### Motivation for this change

Having the realtime kernels in nixpkgs.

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
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I did not test-build this because this may take a rather long time on my machine and I want some feedback first.

As this was inspired by the [musnix](https://github.com/musnix/musnix/) project, I ping them here:

@henrytill
@magnetophon

I imported the kernels into the `all-packages.nix` as an extra attribute to not spam the main namespace. I'm not sure whether this is wanted, but I guess people who do care find what they need and people who do not care are not bothered by that, right?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59268
base-commit: b19ccfff73802f7acb0aafddad06d3debdc14f55
