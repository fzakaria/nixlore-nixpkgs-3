From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] patchutils: 0.3.3 -> 0.3.4, keep 0.3.3 for fetchpatch
Date: Sat, 13 Apr 2019 21:25:33 +0000
Message-ID: <59422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59422
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See #38618

Closes #38618

This upgrades patchutils from 0.3.3 -> 0.3.4. However, there were issues with its usage from `fetchpatch` combined with patchutils 0.3.4. One of the possible solutions that was raised by @dezgeg was to add both versions of patchutils. That is what I have attempted to to in this PR. 

To test whether `fetchpatch` still works:

```
nix-build -A pkgs.clightning.patches .
```

Tried the following to see whether both versions of patchutils are working:

```
nix-build -A pkgs.patchutils_0_3_3 .
result/bin/lsdiff
nix-build -A pkgs.patchutils_0_3_4 .
result/bin/lsdiff
```

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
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
GitHub: https://github.com/NixOS/nixpkgs/pull/59422
base-commit: 05a53ecd827c5910e34171e7681c56913b29add1
