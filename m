From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Sun, 08 Jan 2017 04:04:43 +0000
Message-ID: <21403.c271128320@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-271128320
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've hit a roadblock right now, getting the storage configuration deterministic.

Storage configuration currently looks like this:

```nix
{
  storage.disk.foo.match.physicalPos = 1;

  storage.partition.part1 = {
    size.mib = 500;
    targetDevice = "disk.foo";
  };
  storage.partition.part2 = {
    size = "fill";
    targetDevice = "disk.foo";
  };

  fileSystems."/boot" = {
    fsType = "vfat";
    storage = "partition.part2";
  };
  fileSystems."/" = {
    fsType = "ext4";
    storage = "partition.part2";
  };
}
```

This matches the first physical disk enumerated by the kernel during partitioning and creates two partitions, the first (`part1`) with 500 MiB and the second (`part2`) fills up the rest of the disk. Note that the matcher here is the crux of this whole problem: Once we're done partitioning, the match on the first physical might no longer apply and might likely match a different disk.

The way to achieve determinism (config-wise) is that whenever we match a device we first check whether partitioning has already happened (which is the tricky part here) and if not, we run the actual matcher (in this case it's `physicalPos`) and continue walking the device tree. Every storage option tuple (`disk.foo`, `partiton.part1`, ...) is a so-called `device specification` (or shortly `devspec`) which designates a particular node in the device tree. The tree is built by referencing devspecs in `targetDevice(s)` or `storage` (within `fileSystems` and `swapDevices`).

Intended result: Whether you use the above for partitioning a system or for booting a system shouldn't make a difference.

My initial take on this was to hash every devspec with SHA-1, truncate it to 128 bit UUID length and use it for every filesystem. The problem however is that file system UUIDs are not generally supported the same way by all file systems. Some do not seem to have a form of UUID at all and others use different identifier variant, like for example vfat (it's a 32bit volume identifier).

Even if we could force some kind of UUIDs to be used among all file systems, we still have to go great lengths to identify the root device of the underlying file system (for example if you have several nested containers such as LUKS or LVM) so that we go down the `storage.*` specification and recurse up towards the root device until we find a valid UUID.

Another idea that would solve this is to punch a hole into the root device (like for example at the end), fill it with the devspec info and leave that region unpartitioned/unused. Problematic however is that while most file systems have a pretty good understanding about their own boundaries, there might be file systems or other container types out there which either try to always use the full device boundaries, can't even created with specific boundaries or might even do something completely unexpected. This is a problem you'll run into if you want to use file system on a full device without a disklabel.

A quite fragile way to circumvent this is to put the devspec only into those devices where it's easily possible to add holes.

Nevertheless, the biggest downside of this is that people might notice that fdisk & friends show unpartitioned areas which might be confusing, so *if* we go that route we need to not only note about this in the documentation but also show this notice during partitioning just to be sure :-)

Of course, there is another option, which is not making it deterministic *at all* and use `nixpart` as an intermediate state similar to `nixos-generate-config`. However, I'd like to avoid this, because it makes it difficult to detect changes and also complicates remote deployments (instead of just copy-closure, we'd need to issue nixpart, fetch new config and then rebuild). We already had this so far in nixpart 0.x and while it works reasonably well for the Hetzner backend, it complicates things a lot (we need to evaluate twice and keep the extra config for the physical spec in the machine's state db).

The last thing that comes to my mind would be to force the user to set labels everywhere. We could autogenerate them, but with fs labels we have the same issues as with the UUID approach and things look even more grim, because not only does the length limit differ, the file systems also have different rules about which characters are allowed.

So is the way I'm approaching this too complicated and am I missing something obvious? Ideas and comments greatly appreciated.
