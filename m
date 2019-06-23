From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Sun, 23 Jun 2019 22:09:47 +0000
Message-ID: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add `intel-compute-runtime` aka NEO, Intel's new open-source OpenCL GPGPU driver, which replaces Beignet for newer Intel processors.

## TO INSTALL
```
hardware.opengl.extraPackages = with pkgs; [ intel-compute-runtime ];
```
Note that this driver may be installed in parallel with `intel-ocl`. The latter provides an OpenCL device for the CPU, not the iGPU; relative performance may differ depending on workload.

## TODO:
- ~~Update to later versions as much as possible~~
- ~~Finalise changes to `cc-wrapper.sh` and push them into `build-support` on `staging`~~
- ~~Find a way to automatically make gmmlib and IGC available to the driver instead of requiring the user to add them to `opengl.extraPackages`~~
- ~~Assess if there is a saner way to package opencl-clang and its patches~~
- Push .cmake patches upstream?
- ~~Prepare for opencl-clang_8 etc.~~
- Would it make sense to put this under llvmPackages?
- Check and fix tests where possible

## NOTES
- ~~The SPIRV-LLVM-Translator and OpenCL Clang projects have seperate branches and releases depending on LLVM version; I targeted LLVM 7 as that's what we have in release now. On my system I am running these patches rebased onto `release-19.03` and it appears to be working well.~~
- ~~Built largely as per instructions here: https://github.com/JacekDanecki/compute-runtime/wiki/How-to-build-Neo-components-(system-llvm-clang-7)~~
- cc-wrapper.sh has to be modified as the extra options it passes cause Clang to barf with errors about unrecognised flags when attempting to compile with `-cc1`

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
cc @volth @OpenSourceAnarchist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63705
base-commit: b291f2a9953d48d6edc5c73776db9ba289ccf213
