From: "eugenezastrogin" <eugenezastrogin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] moc: refactor options, add patches
Date: Fri, 03 May 2019 10:49:16 +0000
Message-ID: <60859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60859
X-GitHub-Login: eugenezastrogin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for conditional compile options, add pulseaudio and ffmpeg4
support patches.

###### Motivation for this change

Unfortunately, previous version of this package was very basic and did not allow for conditional compile options.

Also, it lacked pulseaudio support (it was added with a patch, courtesy of [marienz](https://moc.daper.net/node/831)) and it wouldn't work properly with ffmpeg 4 (support also added via patch, see [here](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/moc)). I had to change patch formats a bit so that it would work OOTB with nix.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60859
base-commit: 9a0596ee9738d8e23f9b8d628604c3a6c2517613
