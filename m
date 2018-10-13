From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openjdk: 10.0.2 -> 11.0.1
Date: Sat, 13 Oct 2018 17:27:03 +0000
Message-ID: <48326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48326
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Major TODOs:

- [x] JRE is deprecated, they recommend using `jmod`
- [x] ARM doesn't build openjdk but uses oraclejdk
   - ~get them building~
      - ~need bootstrap jdk for ARM~
   - ~update oraclejdk to 11 too~
   - [x] realize that 10 wasn't working on ARM anyway (#48649)
- [ ] Consider reusing some of the AdoptOpenJDK build scripts? https://github.com/AdoptOpenJDK/openjdk-build
- [x] Update darwin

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48326
base-commit: c7f4c0350c6ae5d043be6e3a39ae9cd7fe69db58
