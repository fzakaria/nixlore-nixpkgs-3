From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.dask: 2.6.0 -> 2.9.0
Date: Mon, 16 Dec 2019 05:04:27 +0000
Message-ID: <75743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75743
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
tried bumping this instead of disabling odo. Appears odo is just not compatible with dask>=2.0

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

failures are broken on master
```
[18 built (6 failed), 5 copied (15.1 MiB), 6.4 MiB DL]
error: build of '/nix/store/zfyy2r88szks3zixwcvlbqjbljry54lz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/75743
7 package failed to build:
python37Packages.blaze python37Packages.dask-ml python37Packages.datashader python37Packages.odo python37Packages.rl-coach python37Packages.starfish python37Packages.streamz

19 package were built:
python37Packages.aplpy python37Packages.caffe python37Packages.dask python37Packages.dask-glm python37Packages.dask-image python37Packages.dask-jobqueue python37Packages.dask-mpi python37Packages.dask-xgboost python37Packages.distributed python37Packages.glymur python37Packages.image-match python37Packages.intake python37Packages.pims python37Packages.pyfftw python37Packages.scikitimage python37Packages.slicedimage python37Packages.stumpy python37Packages.stytra python37Packages.sunpy
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75743
base-commit: 303c94493c36406159c033aa9100e4aac534e366
