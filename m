From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] radeontool: 1.5 -> 1.6.3
Date: Fri, 06 Sep 2019 18:42:40 +0000
Message-ID: <68220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68220
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing broken @ryantm updates

I don't have a radeon card, so i couldn't fully test, but the binaries are properly linked and seem to work.

Essentally followed the archlinux build https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/radeontool
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
# was broken before
$ nix path-info -Sh ./result
/nix/store/5mcnbpfg7ivlfrq24vagqgg4l88g31zy-radeontool-1.6.3      27.2M
```
```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68220
1 package were build:
radeontools
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68220
base-commit: 6d7282d74a66dd96df3cfd400429b7aa1a694069
