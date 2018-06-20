From: "aerusso" <aerusso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Correctly importing ZFS pools, and nixos-generate-config perl-ness
Date: Wed, 20 Jun 2018 02:35:23 +0000
Message-ID: <42178.c398605493@nixpkgs.nixlore.dev>
In-Reply-To: <42178@nixpkgs.nixlore.dev>
References: <42178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42178#issuecomment-398605493
X-GitHub-Login: aerusso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this referenced in zfsonlinux/zfs#4943, and I wanted to point to `zfs-import.target` merged in zfsonlinux/zfs#6764 (and the yet to be merged integration of this target into zfs dracut integration, zfsonlinux/zfs#6964).

I was actually unaware of some of the complexities of getting all devices to become available---`udevadm settle` has always been sufficient in the cases I've seen. Ideally, all this wait logic should be hidden behind `zfs-import.target` (and possibly later `zfs-import@`*pool*`.service`). However, at the moment I don't believe it addresses your concerns over partially available pools.

I've rebased the zready patch, and half-integrated it with the zfs-mount-generator, but there were many comments in that PR that need to be addressed. The zready patch would allow for much faster boots on systems that have nonessential pools that take a long time to import, so merging it would certainly be preferred.
