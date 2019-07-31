From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Permission denied when mounting Android device
Date: Wed, 31 Jul 2019 07:20:42 +0000
Message-ID: <65626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65626
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Following the instructions for MTP with jmtpfs results in a "permission denied" error.

**To Reproduce**
Steps to reproduce the behavior:
1. Connect a phone via USB.
1. Answer "OK" to the "Using USB to transfer files?" prompt
1. Follow [the instructions](https://nixos.wiki/wiki/MTP):
    ```
    $ nix-env -f "<nixpkgs>" -iA jmtpfs
    installing 'jmtpfs-0.5'
    these paths will be fetched (0.04 MiB download, 0.14 MiB unpacked):
      /nix/store/akv80ighdp17hivl0rvf6r81c5s8jk61-jmtpfs-0.5
    copying path '/nix/store/akv80ighdp17hivl0rvf6r81c5s8jk61-jmtpfs-0.5' from 'https://cache.nixos.org'...
    building '/nix/store/9vi7gvrygwz972cz2j6fgq0fmqln01xk-user-environment.drv'...
    created 1 symlinks in user environment
    $ mkdir mountpoint
    $ jmtpfs mountpoint
    Device 0 (VID=2e04 and PID=c026) is a Nokia 6.1.
    libusb_open() failed!: Permission denied
    LIBMTP PANIC: Unable to initialize device
    terminate called after throwing an instance of 'MtpErrorCantOpenDevice'
      what():  Can't open device
    Aborted
    ```
**Expected behavior**
The device should be mounted.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.03.173085.ecc64b374b2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65626
