From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] swift: 4.3.2 -> 5.0.1
Date: Thu, 02 May 2019 10:14:57 +0000
Message-ID: <60744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60744
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated Swift to version 5.0.1. This needed relatively minor changes, the biggest one is the addition of the `NIX_LDFLAGS_BEFORE` variable to help the internal clang that is being built during the Swift build process.

I also updated the patches and added two additional ones. One has been filed as an [upstream build issue](https://github.com/apple/swift-corelibs-libdispatch/pull/474), so it can be removed once this trickles down. The other causes the Swift build system not to create its own versions of libicu and libc++.

Some older build tweaks could be removed, because they no longer appear to have an effect.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60744
base-commit: c2ac3f9f013f85153c435a1ac1cbd2f80acb7556
