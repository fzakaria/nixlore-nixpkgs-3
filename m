From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zpool-trim.service: Enable choosing pools
Date: Wed, 13 Nov 2019 03:11:14 +0000
Message-ID: <73322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73322
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Unlike `services.zfs.autoScrub`, you can't choose which pools to affect with `services.zfs.trim`. This was an issue for me when my HDD pool caused any userland `zfs`/`zpool` processes to hang for some reason while it tried to trim the HDD pool (and failed after 5min, probably from systemd killing it, which then allowed the userland processes to continue). When I used this patch to only trim my SSD pool, everything went fine.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Mic92, is this a good enough reason to go back to `script` from `ExecStart`? I could do it with a one-liner, but it just seemed very messy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73322
base-commit: ca9be2e872694579a4a541d5d6f1b6f53bde1d12
