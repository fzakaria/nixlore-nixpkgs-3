From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] squashfsTools: 4.4dev_20180612 -> 4.4
Date: Sat, 07 Sep 2019 17:49:50 +0000
Message-ID: <68275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68275
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Squashfs-tools 4.4 has been released upstream. See also [the release notes for 4.4](https://github.com/plougher/squashfs-tools/blob/52eb4c279cd283ed9802dd1ceb686560b22ffb67/README-4.4).

> Welcome to Squashfs 4.4.  This is the first release in over 5 years, and
there are substantial improvements: reproducible builds, new compressors,
CVE fixes, security hardening and new options for Mksquashfs/Unsquashfs.

Particularly interesting for us, output is now reproducible, so we no longer need to keep the patches for that. I built a squashfs image twice on different machines with this version, and the sha256sums of the images matched.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date (I don’t think there is any that needs changing.)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

I am the maintainer of this package.

* @charles-dyfis-net, you added the 4k alignment patch in f15d9d5123f9dfd97ac292ebc0643d0d7c4e7282. I updated this patch to apply to 4.4, and I verified that `mksquashfs` still lists the option in `-help`, but I haven’t verified that it still works, is there anything you would like to test?
* @matthewbauer, you added Darwin support in 6cd5863060a48b7d0331dd2f69a7cfd43417d4a3. I updated this patch to apply to 4.4, but I don’t use Darwin, so I could not test if it still works. Do you want to have a look at the changes?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68275
base-commit: 925501a5d5541bb62e6b24daea1883304b4c3fd2
