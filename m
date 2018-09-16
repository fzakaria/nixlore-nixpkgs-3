From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lightdm: use systemd.tmpfiles
Date: Sun, 16 Sep 2018 11:07:12 +0000
Message-ID: <46734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46734
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A while ago I noticed with elementary that the data dir `/var/lib/lightdm-data/<username>` didn't have the correct permissions for their wallpaper switcher to set the greeters wallpaper (that is create a file there called `wallpaper`).

So this is a general improvement that came out of that.

###### For Clarity
I deleted `--log-dir=/var/log --run-dir=/run` in `execCmd` because these will be set to `/var/log/lightdm` and `/var/run/lightdm` by default.

Also the correct `home` location is `/var/lib/lightdm`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46734
base-commit: 0e33c56662eb3f072e22950ebf8cf8d7969f078d
