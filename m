From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS is unable to boot when a disk fails to mount
Date: Tue, 12 Dec 2017 10:05:57 +0000
Message-ID: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a RAID 1 using btrfs over 2 HDDs. It is configured in the `hardware-configuration.nix` that they get mounted at boot. But that fails...

```
Dec 12 09:20:20 nas systemd[1]: Reached target Sound Card.
Dec 12 09:21:48 nas systemd[1]: dev-disk-by\x2duuid-0cb33817\x2d6ee2\x2d41e4\x2d8531\x2d89c08b5a7327.device: Job dev-disk-by\x2duuid-0cb33817\x2d6ee2\x2d41e4\x2d8531\x2d8
Dec 12 09:21:48 nas systemd[1]: Timed out waiting for device dev-disk-by\x2duuid-0cb33817\x2d6ee2\x2d41e4\x2d8531\x2d89c08b5a7327.device.
Dec 12 09:21:48 nas systemd[1]: Dependency failed for /data.
Dec 12 09:21:48 nas systemd[1]: Dependency failed for Local File Systems.
Dec 12 09:21:48 nas systemd[1]: local-fs.target: Job local-fs.target/start failed with result 'dependency'.
Dec 12 09:21:48 nas systemd[1]: local-fs.target: Triggering OnFailure= dependencies.
Dec 12 09:21:48 nas systemd[1]: data.mount: Job data.mount/start failed with result 'dependency'.
Dec 12 09:21:48 nas systemd[1]: dev-disk-by\x2duuid-0cb33817\x2d6ee2\x2d41e4\x2d8531\x2d89c08b5a7327.device: Job dev-disk-by\x2duuid-0cb33817\x2d6ee2\x2d41e4\x2d8531\x2d8
Dec 12 09:21:48 nas systemd[1]: Reached target Timers.
Dec 12 09:21:48 nas systemd[1]: Reached target System Time Synchronized.
Dec 12 09:21:48 nas systemd[1]: Starting Create Volatile Files and Directories...
Dec 12 09:21:48 nas systemd[1]: Reached target Login Prompts.
Dec 12 09:21:48 nas systemd[1]: Reached target All Network Interfaces (deprecated).
Dec 12 09:21:48 nas systemd[1]: Reached target Network.
Dec 12 09:21:48 nas systemd[1]: Reached target Network is Online.
Dec 12 09:21:48 nas systemd[1]: Reached target User and Group Name Lookups.
Dec 12 09:21:48 nas systemd[1]: Reached target Host and Network Name Lookups.
Dec 12 09:21:48 nas systemd[1]: Reached target Sockets.
Dec 12 09:21:48 nas systemd[1]: Started Emergency Shell.
```
Workaround: Remove the mount from configuration and mount manually.

```
[root@nas:~]# time mount -L data /data

real	0m10.212s
user	0m0.003s
sys	0m0.254s
```

It's strange that systemd waits 1m 30s and can't mount ut while manual mounting takes 10 seconds!

I had the same issue with bcachefs over 2 devices.

### Steps to reproduce



## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 17.09.2281.b4a0c011e81 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2281.b4a0c011e81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32588
