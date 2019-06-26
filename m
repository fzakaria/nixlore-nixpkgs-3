From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: support running the testsuite.
Date: Wed, 26 Jun 2019 11:58:29 +0000
Message-ID: <63808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63808
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I needed to submit a patch to GCC and they want confirmation of no regressions in the testsuite, and so I ended up using this expression with `nix-build` (parts specific to GCC trunk & my own patches omitted):
```nix
with import <nixpkgs>{};
gcc9.cc.overrideAttrs (gcc: {
    nativeBuildInputs = (gcc.nativeBuildInputs or []) ++ [ expect dejagnu ];
    builder = ./builder.sh; # with the changes in this PR
    doCheck = true;
    checkFlags = "-k";
})
```
Sadly, not all tests pass (it's unclear to me how many of those are broken upstream), so `doCheck = true` can't be turned on by default yet, but:
* `expect` and `dejagnu` dependencies are needed to run the test suite in the first place
* the `builder.sh` change allows `crt{1,i}.o` to be found for linking executable tests

Overall, this did work well enough for me to be able to confirm the lack of regressions (by building GCC trunk and GCC trunk + my patch, and comparing the `.sum` files in the resulting build dirs).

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63808
base-commit: 4f499b1108bcd1a882ddb469bb016c3b9805acf4
