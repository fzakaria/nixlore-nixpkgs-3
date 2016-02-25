From: "kklas" <kklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Thu, 25 Feb 2016 13:38:52 +0000
Message-ID: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447
X-GitHub-Login: kklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`.
- [x] Built on platform(s): NixOS amd64
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Fixes #13058 

After investigating my problem #13058 I found out partitions couldn't be mounted as non read-only because mdmon wasn't started in initrd because the binary wasn't included, so I added it.

The other problem was raids syncing after every boot. This happens because arrays aren't clean on shutdown. I fixed this by adding systemd services for starting/stopping mdmon to ensure proper shutdown. The mdmon@.service is actullay called for by udev rules in https://github.com/nixos/nixpkgs/blob/0e32206a8610bf76bf5e82af4f6dd510a83a3d1d/nixos/modules/tasks/swraid.nix#L12 but is missing.

Referencing this:
https://git.centos.org/blob/rpms!mdadm.git/8c89314bd54c3fdc59cad75f6cc4505a30a8e8fb/SOURCES!mdadm-3.2.6-systemd-various-fixes-for-boot-with-container-arrays.patch
https://github.com/neilbrown/mdadm/blob/master/systemd/mdmon@.service
https://github.com/neilbrown/mdadm/blob/master/systemd/mdadm.shutdown

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13447
base-commit: 19b92ce265db5b4fa27428e726ab566f7b110ba4
