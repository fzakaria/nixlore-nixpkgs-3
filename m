From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux>3.19.x fails to mount root ZFS on NVMe during stage 1
Date: Sat, 14 Nov 2015 09:51:27 +0000
Message-ID: <11003.c156679621@nixpkgs.nixlore.dev>
In-Reply-To: <11003@nixpkgs.nixlore.dev>
References: <11003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11003#issuecomment-156679621
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to sneak in a reboot. Here's what I found:

NVMe device nodes do show up in `/dev/` - all of them:
- `/dev/nvme0`
- `/dev/nvme0n1`
- one for each partition: `/dev/nvme0n1p${PARTITIONNUMBER}`

`zpool import` sort of works (but not really):
```
/ # zpool import POOLbakemono
cannot mount 'POOLbakemono': Input/output error
/ # zpool import POOLbakemono
cannot import 'POOLbakemono': a pool with that name already exists
use the form 'zpool import <pool | id> <newpool>' to give it a new name
```
After that, the pool seems to be online. Nevertheless, `Input/output error` is not something I'd like to ignore without knowing the cause.

Anything else I should try?

**EDIT** I've rebooted the machine to the old kernel for the time being.

**EDIT** Could this be a result of the bogus mountpoints defined for the pool itself?

**EDIT** I just tried to import my pools using the `-N` flag, and this just works without throwing any error. In other words:
```
/ # zpool import -N POOLbakemono
/ # zpool import -N POOLbkmn-sata-1v2m
/ #
```
I imported my other pool as well though it's not essential for booting. As one can see, no error is reported.

**EDIT** I've gone through my journal after an old-kernel boot and found a few things related to ZFS that may provide hints.
```
Nov 14 14:38:23 bakemono mount[818]: filesystem 'POOLbakemono' cannot be mounted using 'mount'.
Nov 14 14:38:23 bakemono mount[818]: Use 'zfs set mountpoint=legacy' or 'zfs mount POOLbakemono'.
Nov 14 14:38:23 bakemono mount[818]: See zfs(8) for more information.
```
```
Nov 14 14:38:23 bakemono zfs-import-POOLbkmn-sata-1v2m-start[937]: cannot open 'POOLbkmn-sata-1v2m': no such pool
```
```
Nov 14 14:38:25 bakemono mount[1144]: filesystem 'POOLbkmn-sata-1v2m' cannot be mounted using 'mount'.
Nov 14 14:38:25 bakemono mount[1144]: Use 'zfs set mountpoint=legacy' or 'zfs mount POOLbkmn-sata-1v2m'.
Nov 14 14:38:25 bakemono mount[1144]: See zfs(8) for more information.
Nov 14 14:38:25 bakemono systemd[1]: POOLbkmn\x2dsata\x2d1v2m.mount mount process exited, code=exited status=1
```
