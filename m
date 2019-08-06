From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setup.sh: rewrite stripHash
Date: Tue, 06 Aug 2019 05:27:39 +0000
Message-ID: <66161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66161
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It really bugged me when I discovered that `stripHash --foo` failed with an error so I decided to fix it. While I was at it, I figured I could get rid of the external command invocation as Bash is perfectly capable of doing the necessary string manipulation itself.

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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I tested the new `stripHash` function in isolation using `nixpkgs.bash` and in all cases I tested it matches behavior with the old one (except for the case where the argument starts with `--`, which simply failed in the old one but works in the new).

I have not actually run any builds with this as it requires rebuilding the entire world (due to changing stdenv) and I don't have the patience to do that locally. I'm not sure if there's any packages that can serve as a simple testbed for stdenv changes.

I realize the changes outside of `basename --` may be a little arcane, but it just bugged me to run two external commands when I could get rid of all additional processes outside of `basename` altogether. On my machine direct manipulation is ~70x faster than invoking an external command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66161
base-commit: b95130133a0c5144fc6875f328b58076a8f10c65
