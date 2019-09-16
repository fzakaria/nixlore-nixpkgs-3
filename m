From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/30] Don't use deprecated dbusdirs
Date: Mon, 16 Sep 2019 03:53:29 +0000
Message-ID: <68875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68875
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
✌️etc/dbus-1/system.d for third party packages.
This is a mix of upstream patches of my own, other people's yet to be merged patches, and using the configure flags projects provided.

There's still a few more I'd like to get but didn't have time for
- hplip
- system-config-printer
- ~wpa_supplicant~
- rtkit
- ~rpm-ostree~

###### Upstream PRs/MRs

- [x] https://github.com/fwupd/fwupd/pull/1356
- [x] https://github.com/blueman-project/blueman/pull/1103
- [ ] https://github.com/mate-desktop/mate-settings-daemon/pull/296
- [ ] https://gitlab.gnome.org/GNOME/network-manager-iodine/merge_requests/2
- [ ] https://gitlab.gnome.org/GNOME/NetworkManager-fortisslvpn/merge_requests/11
- [ ] https://gitlab.gnome.org/GNOME/NetworkManager-openconnect/merge_requests/9
- [x] https://gitlab.freedesktop.org/libfprint/fprintd/merge_requests/16
- [ ] https://gitlab.freedesktop.org/cups-pk-helper/cups-pk-helper/merge_requests/2
- [x] https://github.com/coreos/rpm-ostree/pull/1903
- [x] https://github.com/strongswan/strongswan/pull/150
- [ ] https://github.com/svanderburg/disnix/pull/14
- [ ] https://github.com/openSUSE/snapper/pull/492

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68875
base-commit: 14f5e9293c431762bf7811dba2cb73fb4bf716ad
