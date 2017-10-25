From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.IOPager: 0.06 -> 0.39 (for sqitch)
Date: Wed, 25 Oct 2017 16:16:00 +0000
Message-ID: <30798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30798
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There's a bug when running `sqitch log` due to this very old version of IOPager. The bug is reported here, without resolution: <https://groups.google.com/d/msg/sqitch-users/pKCrK4cMIMI/baCsatToDwAJ>
```
Can't locate object method "TIESCALAR" via package "IO::Pager::Unbuffered"
at /nix/store/y5fas16nfwaqsz5wm1midmw5h7i7vf5b-perl-IO-Pager-0.06/lib/perl5/site_perl/5.24.2/IO/Pager/Unbuffered.pm line 26.
```
It turns out that upgrading IOPager to 0.39 resolves the bug. Besides sqitch, there don't seem to be any other packages in nixpkgs that use IOPager.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30798
base-commit: 63bbada520fff237adf97dd5c846371df4e06c64
