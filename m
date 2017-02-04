From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-ocl: init at r4.0-59481
Date: Sat, 04 Feb 2017 20:47:42 +0000
Message-ID: <22448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22448
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Makes the official (nonfree) Intel OpenCL runtime available for use by OpenCL-enabled programs.

I'm not 100% certain that this doesn't already exist in nixpkgs, but no existing package with "ICD" in the name provides an ICD file like this one does.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I may attempt to put together a section in the NixOS manual on OpenCL sometime; for now, I'll dump the documentation here:

The libraries in this package are not intended to be accessed directly, but by an ICD loader such as `ocl-icd`. To use this package, `ocl-icd` needs to be aware of the location of the ICD file contained in this package at `etc/OpenCL/vendors/intel.icd`. On NixOS, it is recommended to do this by adding this package to the OpenGL driver in `configuration.nix`:

```nix
{
  hardware.opengl.extraPackages = [ pkgs.intel-ocl ];
}
```

This creates a symlink to the ICD file in `/run/opengl-driver/etc/OpenGL/vendors`, which is `ocl-icd`'s default search directory.

Alternatively, the `OPENCL_VENDOR_PATH` environment variable can be used to override `ocl-icd`'s search path. For example, `hashcat3` could be started as follows:

```sh
mkdir icds
ln -s /nix/store/mx26nqd8a1dr0a5a04p1q3zqq6cmw3by-intel-ocl-r4.0-59481/etc/OpenCL/vendors/intel.icd icds/intel.icd
# ICDs for other hardware types can be added as well, e.g.
ln -s /nix/store/cbvfqhv1g244shk0rfa6x5rvg3gz6w1s-nvidia-x11-375.26-4.4.45/etc/OpenCL/vendors/nvidia.icd icds/nvidia.icd
OPENCL_VENDOR_PATH=./icds hashcat
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22448
base-commit: a2c867fd394306bf28804696eef67c9bb7ffbbcb
