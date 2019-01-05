From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] scribus: Add an icon
Date: Sat, 05 Jan 2019 18:26:43 +0000
Message-ID: <53456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53456
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Scribus has no desktop icon currently. I’ve checked in the source tarball, and there is nothing good here: only a low-res icon.

###### Things done

I’ve got a SVG file from [this page](https://wiki.scribus.net/canvas/Promotion_material) on the Scribus Wiki and edited it a bit to get a square file and center the circle. Since the icon is not present in the source tarball, I’ve put this resource in `nixpkgs`. I’m not sure if it is a good thing or not, let me know if you have a better idea on how to do this.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I have also checked the possibility to backport it to `release-18.09`: it would require one more action to create the `.desktop` file since Scribus 1.4.6 does not include one. I have already defined one for a wrapper in my [Nix channel](https://github.com/ejpcmac/jpc-nix/blob/master/pkgs/scribus-with-icon/default.nix#L6-L13) so I could port it easily to `release-18.09` if it is OK to proceed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53456
base-commit: e5512a158c96d370f6ee5b54c6f2e66e5b900b0f
