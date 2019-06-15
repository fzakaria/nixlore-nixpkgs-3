From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arm-embedded GCC breaks Zephyr RTOS on nRF51 (Cortex-M0)
Date: Sat, 15 Jun 2019 02:26:56 +0000
Message-ID: <63143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63143
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgsCross.arm-embedded.buildPackages.gcc9` causes Zephyr RTOS to immediately crash on boot for all non-trivial applications. This also occurs with GCC 7, but I did most of my testing with GCC 9 for easier comparison with Arch Linux's `arm-none-eabi-gcc` package, which has GCC 9.1 and works correctly.

I have reproduced this on the Nordic nRF51822, which has an ARM Cortex-M0 CPU. I have no other hardware available to test.

The output of `diffoscope --tool-prefix-binutils arm-none-eabi- zephyr.nix.strip.elf zephyr.arch.strip.elf` can be seen [here](https://gist.github.com/lopsided98/e55e9b407da5bc713813c26a0875fae1).

Most of the differences seem to be caused by different offsets (which is unexpected, but doesn't seem to be the root cause of the problem), but I did notice this:
```
│  Hex dump of section '.ARM.attributes':
│    0x00000000 412e0000 00616561 62690001 24000000 A....aeabi..$...
│ -  0x00000010 0541524d 2076364b 00060907 4d080109 .ARM v6K....M...
│ +  0x00000010 05436f72 7465782d 4d300006 0c074d09 .Cortex-M0....M.
│    0x00000020 01120414 01150117 0318011a 011e04   ...............
```
This makes me suspect that Nix's GCC is getting confused about the architecture and potentially generating code for the wrong CPU.

### Steps to reproduce

Create a Zephyr application for the nRF51 that calls `k_sleep` in an infinite loop. Compile in a nix-shell environment as shown below. Flash the result to the device and observe that it immediately crashes with a hard fault.

  shell.nix
```
let
  pkgs = import <nixpkgs> { overlays = [ (import ../nix) ]; };
in

with pkgs;

let 
  gcc = pkgsCross.arm-embedded.buildPackages.gcc9;
  binutils = pkgsCross.arm-embedded.buildPackages.binutils;
  toolchain = buildEnv {
    name = "arm-toolchain";
    paths = [ gcc binutils ];
  };
in mkShell {
  name = "water-level-monitor-env";
  buildInputs = with python3Packages; [
    which
    git
    gcc
    binutils
    cmake
    dtc
    gperf
    west
    wheel
    breathe
    sphinx
    docutils
    sphinx_rtd_theme
    sphinxcontrib-svg2pdfconverter
    junit2html
    pyyaml
    ply
    gitlint
    pyelftools
    pyocd
    pyserial
    pykwalify
    colorama
    pillow
    intelhex
    pytest
    gcovr
  ];
  
  GNUARMEMB_TOOLCHAIN_PATH = toolchain;
}
```
This environment is what I use for development, but it cannot be easily reproduced because many of the packages are not in upstream nixpkgs. I can publish these packages somewhere if someone wants to reproduce this environment.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.7-arch1-1-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/ben/Documents/Projects/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63143
