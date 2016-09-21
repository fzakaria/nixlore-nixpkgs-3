From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Wed, 21 Sep 2016 20:19:24 +0000
Message-ID: <18822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows containers to access `/dev/net/tun` by adding an option `containers.<name>.enableTun` that enables the correct capabilities and permissions for the container.

Also adds two generic options `containers.<name>.additionalCapabilitites` and `containers.<name>.allowedDevices` that help adding things like FUSE access (`/dev/fuse`) later down the road.
###### Motivation for this change

This change is useful for programs running in containers trying to set up tunnel interfaces. The current `DevicePolicy` prevents containers from accessing most device files thus explicitly allow `/dev/net/tun`.

Fixes #18708.

/cc @Mic92
###### Things done
- [x] Tested using `nixos-rebuild test`
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18822
base-commit: edddd76165791d0412d23df2ff0af590a8a1f03d
