From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swift: remove i686-linux from platforms, limit to x86-64-linux
Date: Wed, 29 Mar 2017 12:49:42 +0000
Message-ID: <24441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24441
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know that other platforms will fail but it seems likely
since we're using build profile intended for 64bit Ubuntu.

###### Motivation for this change

Hydra failure on 32bit, investigation suggests (Swift doesn't support 32bit Linux)[https://bugs.swift.org/browse/SR-124] although it might be possible [with some effort](https://lists.swift.org/pipermail/swift-dev/2015-December/000030.html).

Hopefully Darwin will be supported soon, but doesn't work yet (if nothing else the build forces the linux build profile).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24441
base-commit: 8ff4c7957a7624283884d6633715b78fea9cf8a0
