From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] khronos-ocl-icd-loader: 6c03f8b -> 2020.03.13
Date: Thu, 26 Mar 2020 18:44:59 +0000
Message-ID: <83441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83441
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Khronos group starts to use tags for release of those repositories:
- https://github.com/KhronosGroup/OpenCL-ICD-Loader
- https://github.com/KhronosGroup/OpenCL-Headers

Use those instead of a “arbitrary” tag in the repo history.

`nix-review` fails on few packages, but as far as I can tell, they are already failing on master:
```bash
$ nix-review wip
32 package marked as broken and skipped:
clang-sierraHack clfswm digitalbitbox gdata-sharp glibcCross linuxPackages_4_4.evdi linuxPackages_hardkernel_4_14.bcc linuxPackages_hardkernel_4_14.can-isotp linuxPackages_hardkernel_4_14.chipsec linuxPackages_hardkernel_4_14.digimend linuxPackages_hardkernel_4_14.evdi linuxPackages_hardkernel_4_14.mba6x_bl linuxPackages_hardkernel_4_14.prl-tools muslCross newlibCross octave-jit php72Packages-unit.php_excel php72Packages.php_excel php73Packages-unit.php_excel php73Packages.php_excel php74Packages-unit.couchbase php74Packages-unit.pcs php74Packages-unit.php_excel php74Packages.couchbase php74Packages.php_excel python27Packages.flitBuildHook python37Packages.nixpart python37Packages.notify python37Packages.pyblock python38Packages.nixpart python38Packages.notify uuagc

15 package failed to build:
airwave arrayfire computecpp computecpp-unwrapped ethash ethminer fluidasserts forge gscan2pdf luxcorerender mandelbulber opencl-info python37Packages.pymc3 python38Packages.pymc3 sasview

82 package built:
beignet blender ccextractor cgminer cl clblas clfft clinfo clmagma darktable driversi686Linux.beignet fahclient fmbt futhark gImageReader hashcat k2pdfopt khronos-ocl-icd-loader leela-zero lutris lutris-free ocl-icd ocrmypdf opencl-clhpp opencl-headers opensubdiv paperless paperwork pdfsandwich pipelight playonlinux pybitmessage python27Packages.Lasagne python27Packages.Theano python27Packages.TheanoWithCuda python27Packages.libgpuarray python27Packages.loo-py python27Packages.pyopencl python27Packages.pytesseract python27Packages.reikna python27Packages.sasmodels python27Packages.tesserocr python37Packages.Theano python37Packages.TheanoWithCuda python37Packages.libgpuarray python37Packages.loo-py python37Packages.paperwork-backend python37Packages.pyocr python37Packages.pyopencl python37Packages.pytesseract python37Packages.reikna python37Packages.sasmodels python37Packages.tesserocr python38Packages.Theano python38Packages.TheanoWithCuda python38Packages.libgpuarray python38Packages.loo-py python38Packages.paperwork-backend python38Packages.pyocr python38Packages.pyopencl python38Packages.pytesseract python38Packages.reikna python38Packages.sasmodels python38Packages.tesserocr qt-box-editor ripgrep-all scallion sdrangel sycl-info tesseract tesseract4 utsushi vobsub2srt waifu2x-converter-cpp wf-recorder wifite2 wine wineStaging wineWowPackages.full winetricks wings xmr-stak
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83441
base-commit: 9d46dea6c5a0092c7c75ffac3c5b12fb43359ee0
