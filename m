From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to configure ZFS event daemon
Date: Mon, 21 Jan 2019 19:16:45 +0000
Message-ID: <54435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54435
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ZFS's event daemon (zed) can't be configured. The config file, together with some shell scripts, is extracted to from `zfsUser` to `/etc/zfs/zed.d/zed.rc` here: https://github.com/NixOS/nixpkgs/blob/1937f1ec06abd3522f8fe8eaf502e219a623cfc5/nixos/modules/tasks/filesystems/zfs.nix#L385

### Steps to reproduce

I tried to override the config file like this:
```nix
environment.etc."zfs/zed.d/zed.rc".text = "...";
```
But that fails with these errors:
```
duplicate entry zfs/zed.d/zed.rc -> /nix/store/g7pfqmkfzv08a9309cricwqak3lha57c-etc-zed.rc
mismatched duplicate entry  <-> /nix/store/g7pfqmkfzv08a9309cricwqak3lha57c-etc-zed.rc
```
That makes sense: in `zfs.nix` a whole directory is assigned to `environment.etc."zfs/zed.d".source`, overriding a file in that directory thus becomes impossible.

A possible solution would be to not copy `zed.rc`. But I can't find a way to "filter" the list of files that is copied to the `environment.etc`.

Looks like this issue is related: #25566

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54435
