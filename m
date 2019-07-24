From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpd-mpris: init at 0.2.3
Date: Wed, 24 Jul 2019 16:35:21 +0000
Message-ID: <65340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65340
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

#### One thing I'm not sure of:

I've add a `postInstall` script that copies the upstream provided user systemd service to the appropriate location in `$out`. I've installed the package and the service file appears in `~/.nix-profile/lib/systemd/user` along with all other user installed packages' user systemd services. However, `systemctl --user enable mpd-mpris.service` fails with:
```
Failed to enable unit: Unit file mpd-mpris.service does not exist.
```
Maybe that's not such a big deal as one can manually link `~/.nix-profile/lib/systemd/user/mpd-mpris.service` to ` ~/.config/systemd/user/default.target.wants/` but I'm pretty sure that's something other packages have handled somehow.

I couldn't find any mention of something to be done in such a case in the manual..

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65340
base-commit: 184beb523653d5058b584b320bdd3d5b8352189f
