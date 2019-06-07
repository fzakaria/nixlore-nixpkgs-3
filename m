From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: enable systemd-tmpfiles-setup and -clean for user sessions
Date: Fri, 07 Jun 2019 06:54:30 +0000
Message-ID: <62813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62813
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We currently have support for system tmpfiles but not the user equivalents. This PR only enables the units so you can stick files in ```~/.config/user-tmpfiles.d``` and have them work as expected.

A next step would be to:
1. create ```systemd.user.tmpfiles.rules``` similar to ```systemd.tmpfiles.rules```
2. patch systemd to look into ```/etc/user-tmpfiles.d``` instead of ```/usr/share/user-tmpfiles.d```
3. write out ```systemd.user.tmpfiles.rules```
Cc: @Infinisil @fpletz

Works fine here with files in ~/.config/user-tmpfiles.d

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62813
base-commit: d22cbb40f5b34ea31f9c8ff0d82ef024178f9219
