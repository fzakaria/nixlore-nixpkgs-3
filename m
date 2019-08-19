From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] directfb: fix build on ARM
Date: Mon, 19 Aug 2019 03:09:12 +0000
Message-ID: <66861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66861
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`directfb` does not currently build on ARM and its source URL is defunct.

###### Things done

I was initially going to apply the [patch that Debian uses](https://salsa.debian.org/debian/directfb/blob/master/debian/patches/0004-Add-missing-files-from-upstream.patch) to fix this issue, but I noticed that the source URL is not longer valid. `tarballs.nixos.org` has a copy, which prevented anyone from noticing that it disappeared. The `directfb.org` domain expired and was taken over by a squatter a couple of years ago.

The main author of the package created a [repository on GitHub](https://github.com/deniskropp/DirectFB), so I switched the package to use that instead. This required adding a package for the `flux` compiler, which was previously run when creating the tarball.

Switching to the GitHub source had the side effect of adding the file that was missing from the autotools created tarball, fixing the build on ARM.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66861
base-commit: 62f8fd75130c23684124428582226a98421328ff
