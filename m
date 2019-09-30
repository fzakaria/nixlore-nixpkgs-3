From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.rasterio: add setuptools
Date: Mon, 30 Sep 2019 14:12:37 +0000
Message-ID: <70059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70059
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
noticed it was broken while reviewing #69801

previous behavior:
```
$ ./result/bin/rio
proj_create: init=epsg:/init=IGNF: syntax not supported in non-PROJ4 emulation mode
Traceback (most recent call last):
  File "/nix/store/ffv9d9pifmip3x24ymxf4nkdfw7jggsl-python3.7-rasterio-1.0.28/bin/.rio-wrapped", line 7, in <module>
    from rasterio.rio.main import main_group
  File "/nix/store/ffv9d9pifmip3x24ymxf4nkdfw7jggsl-python3.7-rasterio-1.0.28/lib/python3.7/site-packages/rasterio/rio/main.py", line 35, in <module>
    from pkg_resources import iter_entry_points
ModuleNotFoundError: No module named 'pkg_resources'
```
current:
```
$ ./result/bin/rio --help
proj_create: init=epsg:/init=IGNF: syntax not supported in non-PROJ4 emulation mode
Usage: rio [OPTIONS] COMMAND [ARGS]...

  Rasterio command line interface.
...
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70059
base-commit: 593867effb2806e9d2f28f326bbab75d53159ac5
