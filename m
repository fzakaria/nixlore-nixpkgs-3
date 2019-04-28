From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libmtp error: Error getting friendlyname.
Date: Sun, 28 Apr 2019 18:14:48 +0000
Message-ID: <60384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60384
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to copy files from my Android smartphone to my notebook using Pantheon Files.

For some files (all videos) i get this error:

`libmtp error:  Error getting friendlyname.`

It is reproducible with this files.

syslog:

```
Apr 28 20:08:23 X230 org.gtk.vfs.Daemon[1924]: mkdir failed on directory /var/cache/samba: Permission denied
Apr 28 20:08:23 X230 org.gtk.vfs.Daemon[1924]: mkdir failed on directory /var/cache/samba: Permission denied
Apr 28 20:08:23 X230 .io.elementary.[12341]: FileUtils.vala:311: Invalid mtp path
Apr 28 20:08:24 X230 .io.elementary.[12341]: FileUtils.vala:311: Invalid mtp path
Apr 28 20:08:26 X230 org.gtk.vfs.Daemon[1924]: mkdir failed on directory /var/cache/samba: Permission denied
Apr 28 20:08:26 X230 org.gtk.vfs.Daemon[1924]: mkdir failed on directory /var/cache/samba: Permission denied
Apr 28 20:08:29 X230 .io.elementary.[12341]: Sidebar.vala:932: Error querying smb://nas.lan/media/ filesystem info: No route to host
```

I noticed that the files seem to be broken. The video player on the smartphone stops playing in the middle...

@worldofpeace any idea?

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172361.cf3e277dd0b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.172361.cf3e277dd0b, nixos-hardware, nixos-unstable-19.09pre177249.dfd8f84aef1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60384
