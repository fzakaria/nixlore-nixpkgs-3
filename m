From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Fri, 11 Aug 2017 10:10:33 +0000
Message-ID: <24386.c321775590@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-321775590
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just discovered why my system still works even when in the presence of the 2 errors.

First I found that my l2arc devices were not working:

```
 ♜ sudo zpool status                                                                                                                                      pts/2 19:53:02
[sudo] password for cmcdragonkai: 
  pool: rpool
 state: ONLINE
status: One or more devices could not be used because the label is missing or
        invalid.  Sufficient replicas exist for the pool to continue
        functioning in a degraded state.
action: Replace the device using 'zpool replace'.
   see: http://zfsonlinux.org/msg/ZFS-8000-4J
  scan: none requested
config:

        NAME                                                                        STATE     READ WRITE CKSUM
        rpool                                                                       ONLINE       0     0     0
          mirror-0                                                                  ONLINE       0     0     0
            dm-name-main-encrypted-ata-ST2000LM003_HN-M201RAD_S321J9BFB03122-part1  ONLINE       0     0     0
            dm-name-main-encrypted-ata-ST2000LM003_HN-M201RAD_S321J9BFB03123-part1  ONLINE       0     0     0
        logs
          mirror-1                                                                  ONLINE       0     0     0
            dm-name-zil-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180196-part2         ONLINE       0     0     0
            dm-name-zil-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180209-part2         ONLINE       0     0     0
        cache
          dm-name-l2arc-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180196-part3         UNAVAIL      0     0     0
          dm-name-l2arc-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180209-part3         UNAVAIL      0     0     0

errors: No known data errors
```

Then I found that the within `/dev/mapper`, the l2arc block devices no longer existed:

```
 ♖ ls /dev/mapper                                                                                                                                         pts/2 19:59:35
control                                                          zil-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180196-part2@
main-encrypted-ata-ST2000LM003_HN-M201RAD_S321J9BFB03122-part1@  zil-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180209-part2@
main-encrypted-ata-ST2000LM003_HN-M201RAD_S321J9BFB03123-part1@
```

My investigation into dmesg showed no errors, and upon restart, I remembered the 2 messages appearing:

```
# this happens twice
Waiting 10 seconds for key file /dev/mapper/luks-key-encrypted to appear .....
```

I tested the actual partitions using:

```
sudo cryptsetup status l2arc-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180196-part3
sudo cryptsetup --test-passphrase luksOpen /dev/disk/by-id/ata-PLEXTOR_PX-G128M6e_P02445180196-part3
sudo cryptsetup status l2arc-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180209-part3
sudo cryptsetup --test-passphrase luksOpen /dev/disk/by-id/ata-PLEXTOR_PX-G128M6e_P02445180209-part3
```

And those partitions are working.

Then it occurred to me, that I have 7 luks devices specified under nixos configuration.nix.

```
luks-key-encrypted
main-encrypted-ata-ST2000LM003_HN-M201RAD_S321J9BFB03123-part1
main-encrypted-ata-ST2000LM003_HN-M201RAD_S321J9BFB03122-part1
zil-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180196-part2
l2arc-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180196-part3
zil-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180209-part2
l2arc-encrypted-ata-PLEXTOR_PX-G128M6e_P02445180209-part3
```

And it turns out that in alphabetical order, `l2arc-...` is ahead of `luks...`.

This meant NixOS at stage 1 tried to unlock the 2 `l2arc-...` devices, but couldn't because both relied on the existence of the unlocked `/dev/mapper/luks-key-encrypted` device. So it showed those 2 failure messages, then it tried to unlock `luks-...` device, which unlocked `/dev/mapper/luks-key-encrypted`, and then all subsequent drives were automatically unlocked and the system proceeded as normal.

Which all the more points to the comments above mentioning the change in the luks order of operations: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-289939950

@NickHu it does appear that since UEFI doesn't allow a unified boot and root, then crypttab should be used. I'm still not sure how NixOS will ask for unlocking a password protected `/crypto_keyfile.bin` and then feed that result into the subsequent luks devices.
