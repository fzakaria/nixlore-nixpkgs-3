From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] [wip] ns3 update + Dce (direct code execution init)
Date: Wed, 30 May 2018 17:07:33 +0000
Message-ID: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It's a bit messy at the moment but I share because I have some trouble generating the python bindings, castxml can't find standard headers such as stddef.h. I've read a few issues about it and tried a few things to no avail.
```
./waf --apiscan=all --no32bit-scan -v
Waf: Entering directory `/home/teto/scratch/source/build'
Modules to scan:  ['antenna', 'applications', 'bridge', 'buildings', 'config-store', 'core', 'csma', 'energy', 'fd-net-device', 'internet', 'lr-wpan', 'lte', 'mobility', 'mpi', 'network', 'point-to-point', 'point-to-point-layout', 'propagation', 'spectrum', 'stats', 'traffic-control', 'uan', 'virtual-net-device', 'wave', 'wifi', 'wimax']
api-scan-gcc_LP64
api-scan-gcc_LP64
api-scan-gcc_LP64
api-scan-gcc_LP64
<ns3modulegen_core_customizations.SmartPointerTransformation object at 0x7f92fba03dd0>
<ns3modulegen_core_customizations.SmartPointerTransformation object at 0x7f5c4c9b5dd0>
<ns3modulegen_core_customizations.SmartPointerTransformation object at 0x7fe54ff56dd0>
INFO Parsing source file "/home/teto/scratch/source/build/ns3/antenna-module.h" ... 
INFO Parsing source file "/home/teto/scratch/source/build/ns3/buildings-module.h" ... 
INFO Parsing source file "/home/teto/scratch/source/build/ns3/bridge-module.h" ... 
warning: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]
<ns3modulegen_core_customizations.SmartPointerTransformation object at 0x7f2470e35dd0>
warning: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]
warning: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]
In file included from /home/teto/scratch/source/build/ns3/bridge-module.h:10:
In file included from /home/teto/scratch/source/build/ns3/bridge-channel.h:21:
In file included from /home/teto/scratch/source/build/ns3/net-device.h:25:
In file included from /home/teto/scratch/source/build/ns3/callback.h:24:
In file included from /home/teto/scratch/source/build/ns3/ptr.h:24:
In file included from /nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/include/c++/7.3.0/iostream:39:
In file included from /nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/include/c++/7.3.0/ostream:38:
In file included from /nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/include/c++/7.3.0/ios:38:
In file included from /nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/include/c++/7.3.0/iosfwd:40:
In file included from /nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/include/c++/7.3.0/bits/postypes.h:40:
In file included from /nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/include/c++/7.3.0/cwchar:44:
/nix/store/lb3kkvyylnbcxn5jad9i11szxlhkpkjq-glibc-2.27-dev/include/wchar.h:35:10: fatal error: 
      'stddef.h' file not found
#include <stddef.h>
         ^~~~~~~~~~
```
To reproduce the problem:
```
nix-shell -E 'with (import <nixpkgs> {}); ns3clang.override { pythonSupport=true; }
$ unpackPhase
$ cd source
$ configurePhase
$ buildPhase
$ ./waf --apiscan=all --no32bit-scan -v
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41264
base-commit: 50602de85e3da378e6ccc449a2a75bc5b5da7d9b
