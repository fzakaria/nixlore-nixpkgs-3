From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] jetbrains.editors: 2018.1.x -> 2018.2 (upgrade using the script)
Date: Thu, 26 Jul 2018 11:31:00 +0000
Message-ID: <44118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44118
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New release in the 2018 series. New features.

###### Things done

This goes beyond https://github.com/NixOS/nixpkgs/pull/44064 in that it fixes the clion build so that clion actually builds.

I've only tested idea-ultimate and clion packages. In case of clion, ~~I looked into patching the bundled gdb, but could not make it work. Does not really matter, it did not work before, and llvm debugger or gdb from users profile can be used instead. The furthest I got with the bundled gdb is~~
```
clion-2018.2/bin/gdb/linux/lib/python3.6 clion-2018.2/bin/gdb/linux/bin/gdb
Fatal Python error: Py_Initialize: Unable to get the locale encoding
zipimport.ZipImportError: can't decompress data; zlib not available

Current thread 0x00007fca468ae740 (most recent call first):
Aborted

PYTHONHOME=clion-2018.2/bin/gdb/linux/lib/python3.6 clion-2018.2/bin/gdb/linux/bin/gdb
Fatal Python error: Py_Initialize: Unable to get the locale encoding
ModuleNotFoundError: No module named 'encodings'

Current thread 0x00007ff2fd02e740 (most recent call first):
Aborted
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44118
base-commit: 01cfa808ff3dac60cf21f0fd8f22ff52ebc33820
