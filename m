From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] treewide: deprecate ip-up.target
Date: Mon, 05 Sep 2016 12:55:48 +0000
Message-ID: <18319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18319
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Systemd upstream provides targets for networking. This also includes a target `network-online.target`.

I would like to see `ip-up.target` completely gone.

In this PR I remove / replace most occurrences since some of them were even wrong and could delay startup. 

There are still references that I'm unsure about:
- `nixos/modules/services/networking/dhcpcd.nix`: is this hook really needed?
- `nixos/modules/services/networking/avahi-daemon.nix`: has ordering `wantedBy` and `before` `if-up.target` which looks plain wrong to me. We should get `avahi-daemon` closer to upstream definition that also includes socket-activation, but this is out of scope of this PR
- `nixos/modules/services/networking/networkmanager.nix`: is this really needed?
- `nixos/modules/tasks/network-interfaces-scripted.nix`: is this needed?
- `nixos/modules/virtualisation/nova.nix`: this module still uses the `jobs` interface, which was deprecated when I started using nixos
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I would be thankful for comments about the remaining occurrences as well as deprecating `ip-up.target`  in general.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18319
base-commit: 3d0c9ba59932643778f1bfa3d6adce2db72703d2
