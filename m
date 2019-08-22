From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] deluge: 1.3.15 -> 2.0.3 [WIP]
Date: Thu, 22 Aug 2019 16:08:49 +0000
Message-ID: <67264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67264
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrade from 1.3.15 to 2.0.3. At the same time we move to py3 and gtk3.

I know that @FRidh is hesitant to add new packages but the problem here is that we don't carry ```pytest-twisted``` which is needed for the tests to run.

Also a ```libtorrent-rasterbar``` update to go along with this.

The toolbar icons don't look great here, but that may be due to my theme/settings.

WIP because the libtorrent change breaks qbittorrent.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Anton-Latukha @Phreedom @domenkozar @ebzzry

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67264
base-commit: b67b08518eb09571e838707e3ffad2b597d027a1
