From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grsecurity: add support for proprietary nvidia video driver
Date: Thu, 27 Apr 2017 18:48:24 +0000
Message-ID: <25276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25276
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Nixos currently lacks off combatibility between the grsecurity enabled linux kernel and the proprietary nvidia video driver.
Two main changes were needed:
1. Apply the grsecurity pax patch for nvidia from the gentoo hardened project.
2. Disabling PAX_RAP and PAX_KERNEXEC_PLUGIN_METHOD_OR in the gsecurity kernel config because nvidia currently are not supporting this features.

Both changes affects only if the combination grsecurity kernel + proprietary nvidia is in use.

Tests are done on my main desktop computer with and without sandboxing (state: channel 17.03-small and channel unstable).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25276
base-commit: 14adea91566019549f33392d4710d9babd0108d7
