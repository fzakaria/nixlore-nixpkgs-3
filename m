From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libselinux: fix cross compilation
Date: Thu, 29 Nov 2018 01:21:57 +0000
Message-ID: <51201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51201
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes the following:
```
  9981 make[1]: Leaving directory '/build/libselinux-2.7/man'
  9982 make -C src install-pywrap install-pywrap
  9983 make[1]: Entering directory '/build/libselinux-2.7/src'
  9984 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: python: command not found
  9985 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: python: command not found
  9986 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: python: command not found
  9987 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: python: command not found
  9988 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: python: command not found
  9989 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: python: command not found
  9990 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: python: command not found
  9991 bash -e exception.sh > selinuxswig_python_exception.i || (rm -f selinuxswig_python_exception.i ; false)
  9992 swig -Wall -python -o selinuxswig_wrap.c -outdir ./  -DNO_ANDROID_BACKEND selinuxswig_python.i
  9993 /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash: swig: command not found
  9994 make[1]: *** [Makefile:169: selinuxswig_wrap.c] Error 127
  9995 make[1]: Leaving directory '/build/libselinux-2.7/src'
  9996 make: *** [Makefile:57: install-pywrap] Error 2
  9997 builder for '/nix/store/4dl2jxsfcapgkaz99ddi35bvm1b6w7a7-libselinux-2.7-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
  9998 error: build of '/nix/store/4dl2jxsfcapgkaz99ddi35bvm1b6w7a7-libselinux-2.7-armv7l-unknown-linux-gnueabihf.drv' failed
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51201
base-commit: 5987c5c694f3910e308beda967192cccf9a63610
