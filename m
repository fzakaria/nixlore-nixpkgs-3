From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Tue, 11 Feb 2020 03:55:16 +0000
Message-ID: <79793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79793
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates the 32-bit ARM bootstrap tarballs to the latest cross-compiled versions built by Hydra in the [`cross-trunk`](https://hydra.nixos.org/jobset/nixpkgs/cross-trunk) jobset. This is required because glibc 2.30 requires at least GCC6 (see https://github.com/NixOS/nixpkgs/pull/66528).

This update is based on the previous one in https://github.com/NixOS/nixpkgs/commit/28f87e414186e2f16a094ac354dfe079965e8fe5.

I have not tested this at all yet, but @thefloweringash [reported armv7l build failures](https://logs.nix.samueldr.com/nixos-aarch64/2020-02-11#3059537;).

The tools are currently hosted on my server, but will need to be moved to tarballs.nixos.org before this is merged.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @samueldr @thefloweringash @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79793
base-commit: 21b808cd76bb3db3ba0cd2053e7a26447d9ed81f
