From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Sat, 27 May 2017 02:55:57 +0000
Message-ID: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
GNU Radio only required a few small tweaks to enable compilation on Darwin. Updated to 3.7.11 [which is compatible with 3.10.1 and includes bugfixes.](https://github.com/gnuradio/gnuradio/blob/v3.7.11/RELEASE-NOTES.md)
- UHD builds on Darwin with no changes, links and works
- qwt6_qt4 was already Darwin enabled, but was missing AGL

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS (using nix-shell --pure)
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- This is my first pull request so I apologize if it is preferred to submit a separate pull per package. 
- There are child gnuradio packages which are still linux-only (small changes for darwin support), but I wanted to improve the PYTHONPATH situation before submitting them. 
- This package produces python outputs, so I propose changing this to a wrapper package which would depend on gnuradio-core and gnuradio-python. gnuradio-python would create a python package using `buildPythonPackage`.
- I had to use DYLD_FRAMEWORK_PATH due to Python27 linking to a pure CoreFoundation, causing QWT/QT to segfault.

Attached is the output log of nox-review:
[gnuradio_qwt6-qt4_uhd_darwin_buildoutput.txt](https://github.com/NixOS/nixpkgs/files/1033249/gnuradio_qwt6-qt4_uhd_darwin_buildoutput.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26144
base-commit: cfe6bd47ed64e29c4e17c4362cb4cf1b1029e415
