From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: don't autodetect platform on armv6/7l
Date: Sat, 06 Oct 2018 03:10:46 +0000
Message-ID: <47953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47953
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

OpenSSL currently generates invalid armv6l instructions when compiled on an armv7l machine because it uses its own system for detecting the architecture, so the autotools [`build_alias` trick](https://github.com/NixOS/nix/pull/1916#issuecomment-387761030) does not work. This type of build seems to be a little controversial and unsupported in nixpkgs, but I think this PR is harmless and makes the build more pure.

###### Things done

This PR explicitly specifies the architecture on armv6l and armv7l, causing the correct instructions to be generated even when building for armv6l on armv7l. This change does not affect other architectures.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47953
base-commit: 02b0836d4273beda31cc005ca8f810bfd4881277
