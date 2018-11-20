From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amass: 2.8.3 -> 2.8.5
Date: Tue, 20 Nov 2018 20:56:43 +0000
Message-ID: <50859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50859
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The updated Amass is shipped with the wordlists in the `wordlists` output. See https://github.com/NixOS/nixpkgs/pull/50490#pullrequestreview-176085536 and https://github.com/OWASP/Amass/pull/56 for the context of this update.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@c0bw3b please review this change providing the wordlists output. Please do not merge it, Amass is not ready on the develop branch and I intend to update this PR once 2.8.4 has been released.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50859
base-commit: 572b514582f9f034d21f456c2ddc695173ffe8ec
