From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] squashfsTools: apply reproducibility patches
Date: Tue, 08 May 2018 13:28:31 +0000
Message-ID: <40175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40175
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, the output of `mksquashfs` is not reproducible. With these patches it is. See #40144 for the full details.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tested this change using the reproduction steps from #40144. With this change, the squashfs image is reproducible without the override workaround.

This does affect the NixOS iso and netboot images, which depend on `squashfsTools`. Could there be any issues there? From the diffs of my own image, there were only a few bytes that differed in the non-reproducible version, but I haven’t diffed the reproducible version against one of the non-reproducible ones.

The contributing guidelines say to also set the `maintainers` field. I can volunteer to be a maintainer, but I’ve only used Nix seriously in the past 48 hours and I am not an expert on `squashfs` either, so if a more qualified person would like to be a maintainer please speak up.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40175
base-commit: a9cbf62c60ad68a54af0a4c10277af6d5655910b
