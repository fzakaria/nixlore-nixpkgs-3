From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: createHome attempts to create home directories before local filesystems are mounted
Date: Wed, 18 Jan 2017 08:44:11 +0000
Message-ID: <21928.c273416180@nixpkgs.nixlore.dev>
In-Reply-To: <21928@nixpkgs.nixlore.dev>
References: <21928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21928#issuecomment-273416180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mounting zfs datasets via zfs native mounting infrastructure is broken in many places on Linux.
For example if one create a bind mount on top of zfs, it is likely the systemd mount target is faster then zfs, when mounting. The bind mount will be present before the underlying mount is ready. Also zfs does not align well with udev. These days we have support for hotplugging, but zfs assumes all hardware is present at boot. I think the only sane solution would be to have a systemd generator, from which systemd can learn what mounts will be created by zfs itself. Until such a generator is written I think we should stick back to zfs's legacy mount feature and specify mountpoints manually. 

Having that said: I suspect that zfs is a special case, because otherwise every service would require `local-fs.target` or we would get way more bug reports in this direction.

**Update** this is the corresponding upstream bug report: https://github.com/zfsonlinux/zfs/issues/4898

**Update** here is even a pull request. I will try to review this shortly: https://github.com/zfsonlinux/zfs/pull/4943
