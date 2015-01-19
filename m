From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: h5py fails to build, but hasn't been changed
Date: Mon, 19 Jan 2015 17:19:58 +0000
Message-ID: <5854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5854
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

the package [h5py](https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fdevelopment%2Fpython-modules%2Fh5py%2Fdefault.nix) recently started [failing](http://hydra.nixos.org/build/18891013) with the following [error message](http://hydra.nixos.org/build/18891013/nixlog/1/tail-reload):

```
cc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/h5py/defs.o -L/nix/store/zaxw7m6ja5zl09czszh4kdrmp878vlwc-hdf5-1.8.14/lib -L/nix/store/zaxw7m6ja5zl09czszh4kdrmp878vlwc-hdf5-1.8.14/lib64 -L/nix/store/l8rhnzq9yxqhv3il4kmzqhkx8q06jzgv-python-2.7.9/lib -R/nix/store/zaxw7m6ja5zl09czszh4kdrmp878vlwc-hdf5-1.8.14/lib -R/nix/store/zaxw7m6ja5zl09czszh4kdrmp878vlwc-hdf5-1.8.14/lib64 -lhdf5 -lhdf5_hl -lpython2.7 -o build/lib.linux-x86_64-2.7/h5py/defs.so
gcc: error: unrecognized command line option '-R'
gcc: error: unrecognized command line option '-R'
error: command 'cc' failed with exit status 1
builder for ‘/nix/store/1nihc066mlh070qbgnmm30k49bjfg6xr-python2.7-h5py-2.3.1.drv’ failed with exit code 1
```

The expression has not been changed, so some external change must have broken it. Updating h5py to the most recent version 2.4.0 didn't fix the issue either.

Does anyone know why the build is trying to pass the option `-R` to `cc`? I thought that was a linker option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5854
