From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-generic-builder: backport to 19.03 add option to disable library-for-ghci
Date: Mon, 08 Apr 2019 07:08:28 +0000
Message-ID: <59146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59146
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a backport of https://github.com/NixOS/nixpkgs/pull/58743 to release-19.03.

The reason this was added to master is described in https://github.com/NixOS/nixpkgs/pull/58743.  At work we are running into the bug described in https://github.com/NixOS/nixpkgs/pull/58743.  Since we are following the release-19.03 branch, we'd like this to be backported.  Then we can use it in our code-base to work around this bug.

Pinging @peti.

This shouldn't cause any recompilations to happen.

(cherry picked from commit b58ecf32c7936564deb68472ad6057b9a313e640)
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59146
base-commit: 09823b58d1932cd8da24189d4582fc3a7c956666
