From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] Mobile updates
Date: Sun, 18 Nov 2018 14:45:46 +0000
Message-ID: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Replaces the androidenv implementation by a new implementation that uses:
* The latest repository specs to generate expressions from (repository2-1.xml)
* A more robust generation strategy that exposes many more plugins
* A more robust autopatching strategy for ELF binaries
* A function composition strategy that makes it easier to maintain androidenv.buildApp and the corresponding Android SDK features a build may need

Furthermore, it updates other mobile build aspects:
* A refactored xcodeenv implementation (iphone build environment)
* A refactored titaniumenv implementation using the new androidenv and xcodeenv environments

###### Status:

Done:
- [X] New androidenv implementation
- [X] Refactored xcodeenv implementation
- [X] Refactored titaniumenv implementation
- [X] Added docs for androidenv to the manual
- [X] Added docs for xcodeenv to the manual
- [X] Added docs for titaniumenv to the manual

Broken packages ported:
- [X] apktool
- [X] adbfs-rootless
- [X] adb-sync
- [X] flashtool
- [X] scrcpy
- [X] gnirehtet

Still to do:
- [x] Use modified autopatchelfHook that can also be used as a CLI
- [x] Add license accepted flag, because the Android SDK requires you to accept a license agreement
- [ ] Readd androidenv.buildGradleApp
- [x] Fix cross compilation (stdenv.cross) and androidPkgs

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50596
base-commit: de9c97c0c872d06799075f18e263b5dd101bd839
