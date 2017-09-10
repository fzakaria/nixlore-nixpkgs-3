From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.gitolite may fail to initialize if dataDir is on non-root filesystem
Date: Sun, 10 Sep 2017 11:21:20 +0000
Message-ID: <29195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29195
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If `services.gitolite` has `dataDir` on a secondary (non-root) filesystem, and the device where this filesystem resides isn't immediately available on boot, then the `gitolite-init` systemd service may execute concurrently with mounting of the secondary filesystem.

In this scenario, `gitolite-init` starts working on the root filesystem within the mount point, then the secondary filesystem gets mounted, and `gitolite-init` suddenly finds itself working on the secondary filesystem. Naturally, this results in corrupted/incomplete gitolite data structures.

This actually happens (quite reliably) for me when working on a DigitalOcean droplet with `dataDir` being on an add-on volume. The volume becomes available to the kernel at approximately 3.4 seconds of system uptime; by then, `gitolite-init` would already start.

### Steps to reproduce

* Install Nixos on a DigitalOcean droplet with an add-on DigitalOcean volume.
* Declare a secondary filesystem residing on the add-on volume.
* Point `services.gitolite.dataDir` into the secondary filesystem.
* Wipe `services.gitolite.dataDir` (to force initialization of gitolite data on boot).
* Reboot.
* Run `systemctl status gitolite-init.service` and observe errors in the log.

## Technical details

* System: 17.03.1817.694529e45d (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1775.56da88a298"
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29195
