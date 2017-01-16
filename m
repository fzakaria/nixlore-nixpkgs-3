From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: createHome attempts to create home directories before local filesystems are mounted
Date: Mon, 16 Jan 2017 14:09:20 +0000
Message-ID: <21928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21928
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a user has `createHome = true` set -- which is the default for normal users and some services, like gitolite -- whatever process tries to create missing home directories runs after `/` is mounted but *before* `local-fs.target` is reached. This seems to work ok if all mounts are explicit in `hardware-configuration.nix` (although I haven't tested this thoroughly), but breaks if, e.g., you have ZFS datasets that are mounted by the `zfs-mount` unit as part of reaching `local-fs.target`; either services like `gitolite-init.service` fail because the home directory they expected to exist hasn't been properly created, or `zfs-mount.service` fails because a bunch of home directories have been created in what it expected to be empty mountpoints.

On my system `local-fs.target` is reached relatively late (it has a bunch of disks to spin up and zpools to import), so anything that needs local filesystems mounted but doesn't explicitly place itself after `local-fs.target` tends to go wrong.

This seems like it should be an easy fix (make whatever service creates the home directories `after = ["local-fs.target"]`), but I can't figure out which service does the deed.

## Technical details

* System: NixOS 16.09
* Nix version: 1.11.4
* Nixpkgs version: 16.09.1465.fd1dbe5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21928
