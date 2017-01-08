From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FUSE fs types don't work with systemd mount units
Date: Sun, 08 Jan 2017 04:32:12 +0000
Message-ID: <21748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21748
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to use `systemd.mounts` and `systemd.automounts` to create an on-demand-mounted SSHFS mountpoint. Unfortunately, when I do, `mount.fuse` can't find the `sshfs` binary even when `pkgs.sshfsFuse` is installed via `environment.systemPackages`; strace shows `mount.fuse` looking in `/no-such-path/sshfs` for it.

It looks like the root cause is that `mount` doesn't pass `$PATH` through to its children for security reasons, and relies on `/bin/sh` having a sensible default path compiled in. Unfortunately, `/bin/sh` on Nix has its default path deliberately removed and replaced with `/no-such-path`. (Why not `/var/setuid-wrappers:/run-current-system/sw/bin` or similar?)

### Steps to reproduce

Write a mountpoint:

    environment.systemPackages = [pkgs.sshfsFuse];
    systemd.mounts = [{
      what = "user@host:path";
      where = "/wherever";
      type = "fuse.sshfs";
      options = "...";
    }];

`nixos-rebuild switch`, and then try to `systemctl start wherever.mount`.

## Technical details

Relevant lines from strace:

    execve("/run/current-system/sw/bin/mount", ["mount", "-t", "fuse.sshfs", "user@host:path", "/wherever"], [/* 43 vars */]) = 0
    [pid 14437] execve("/var/run/current-system/sw/bin/mount.fuse", ["/var/run/current-system/sw/bin/m"..., "user@host:path", "/wherever", "-o", "rw", "-t", "fuse.sshfs"], [/* 39 vars */]) = 0
    [pid 14437] execve("/bin/sh", ["/bin/sh", "-c", "'sshfs' 'user@host:"...], [/* 40 vars */]) = 0
    [pid 14437] stat("/no-such-path/sshfs", 0x7ffe578fdbe0) = -1 ENOENT (No such file or directory)

And here's where the default path in bash gets excised:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/bash/4.4.nix#L46

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21748
