From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: enhances separatedString's description.
Date: Fri, 12 Oct 2018 01:53:29 +0000
Message-ID: <48251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48251
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous description "string" is misleading in the full options
manual pages; they are actually concatenated strings, with a specific
character.

The string `""` has been documented to stay coherent with the previously
deprecated "types.string".


###### Motivation for this change

This is for [nixos-homepage/pull/246](https://github.com/NixOS/nixos-homepage/pull/246), where @ryantm [was curious about listing the type descriptions on the options page](https://logs.nix.samueldr.com/nixos/2018-10-11#1638655;). The particular type desired had to be fixed to be more useful (I think).

To be useful for nixos-homepage, it would need to be backported to 18.09.


###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ⬜ macOS
   - ⬜ other Linux distributions
- ⬜ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ⬜ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- ✔️ Built the docs

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48251
base-commit: ce5da3b1e9659f38482fcac6fa2018ab2e06590b
