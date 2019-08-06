From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] pythonPackages.nipype: 1.1.9 -> 1.2.0
Date: Tue, 06 Aug 2019 02:18:36 +0000
Message-ID: <66150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed nibabel was broken while doing a review.

Actions:
- bumped outdated
- enabled as many tests i could
- added missing dependencies

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

nilearn fails due to scikit-learn broken on master. And I don't want to touch that with a 10ft pole.
```
[6 built (1 failed), 3 copied (30.8 MiB), 8.9 MiB DL]
error: build of '/nix/store/01s3v7971g9prd5v2zw2wiv6gjqz05p1-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/66150
1 package failed to build:
python37Packages.nilearn

15 package were build:
python27Packages.bids-validator python27Packages.delegator-py python27Packages.nibabel python27Packages.nilearn python27Packages.nipy python27Packages.nipype python27Packages.num2words python27Packages.pybids python37Packages.bids-validator python37Packages.delegator-py python37Packages.nibabel python37Packages.nipy python37Packages.nipype python37Packages.num2words python37Packages.pybids
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66150
base-commit: 21e295079b283a496f6b9ccceb478745efcdd5af
