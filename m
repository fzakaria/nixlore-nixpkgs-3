From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ed: fix docs location. Fixes #32150. Supersedes #32315.
Date: Mon, 04 Dec 2017 20:26:39 +0000
Message-ID: <32322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32322
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`DESTDIR` was set manually, but other `installFlags` were missing. Nix could fill the gaps, but that resulted in some wrong directories: man pages ended up in `/nix/store/<hash>-ed/nix/store/<hash>-ed/share/`.
The solution is simple: let nix figure it all out.

#32315 caused mass rebuilding. As suggested by @orivej, I rebased the commit on `staging`.
I now also removed the configureFlags.

Please review the entire default.nix file for further improvements. I 'd be happy to include more 'modernizations' and avoid extra mass rebuilding.

There's no maintainer set. Any volonteers?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.rg/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32322
base-commit: 2a230dd64d2154ceb1ad2512116498257f739753
