From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modprobe vboxsf fails, virtualbox-guest-additions
Date: Thu, 20 Sep 2018 21:28:57 +0000
Message-ID: <47061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47061
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Attempt to install virtualbox-guest-additions. Tried `linuxPackages_latest` and `linuxPackages_testing` and also virtualbox v5.2.18.
`dmesg | grep vbox`
```
[    0.885435] stage-1-init: loading module vboxsf...
[    0.887157] vboxsf: loading out-of-tree module taints kernel.
[    0.887182] vboxsf: Unknown symbol VBoxGuest_RTMemTmpFree (err 0)
[    0.887183] vboxsf: Unknown symbol VBoxGuestIDC (err 0)
[    0.887185] vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexRequest (err 0)
[    0.887189] vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexRelease (err 0)
[    0.887190] vboxsf: Unknown symbol VBoxGuest_RTLogRelGetDefaultInstanceEx (err 0)
[    0.887192] vboxsf: Unknown symbol VBoxGuest_RTStrCopy (err 0)
[    0.887193] vboxsf: Unknown symbol VBoxGuest_RTErrConvertToErrno (err 0)
[    0.887197] vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexCreate (err 0)
[    0.887198] vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexDestroy (err 0)
[    0.887204] vboxsf: Unknown symbol VBoxGuest_RTAssertShouldPanic (err 0)
[    0.887206] vboxsf: Unknown symbol VBoxGuest_RTLogLoggerEx (err 0)
[    0.887208] vboxsf: Unknown symbol VBoxGuest_RTMemTmpAllocTag (err 0)
[    0.887211] vboxsf: Unknown symbol VBoxGuest_RTAssertMsg1Weak (err 0)
[    0.887214] vboxsf: Unknown symbol VBoxGuest_RTAssertMsg2Weak (err 0)
[    0.900375] stage-1-init: modprobe: ERROR: could not insert 'vboxsf': Unknown symbol in module, or unknown parameter (see dmesg)
[   13.594264] vboxdrv: Found 12 processor cores
[   13.613084] vboxdrv: TSC mode is Invariant, tentative frequency 2207999007 Hz
[   13.613085] vboxdrv: Successfully loaded version 5.2.18 (interface 0x00290001)
[   17.545456] IPv6: ADDRCONF(NETDEV_UP): vboxnet0: link is not ready
```


### Steps to reproduce
```nix
{
  virtualisation = {
    virtualbox = {
      guest = {
        enable = true;
      };
    };
  };
}
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.9, NixOS, 19.03.git.d5e99fa (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6377_954d1f4d`
 - channels(root): `"nixos-19.03pre152634.218ce4de508"`
 - nixpkgs: `/home/xps/Downloads/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47061
