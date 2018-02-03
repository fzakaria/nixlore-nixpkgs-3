From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] zfs: refactor - adding new option for support of new native encryption format
Date: Sat, 03 Feb 2018 16:50:46 +0000
Message-ID: <34559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In zfsUnstable there's native encryption available for zfs. However this has some issues and there was a stability patch applied to it on feb 2. That stability patch however forces a new dataset format. Meaning old datasets can only be mounted in read-only mode.

Because of that I did add a new option for the configuration.nix: `    boot.zfs.enableCryptoStability = true;
` (probably should use a better name but couldn't think of it - feel free to make sugestions). This will use latest zfs/spl master with the included stability patches.

Also, I had to update Mic92's patch for NixOS.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34559
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
