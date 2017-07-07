From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS dataset with specified non-legacy mount point does not automount
Date: Fri, 07 Jul 2017 09:31:08 +0000
Message-ID: <27183.c313634444@nixpkgs.nixlore.dev>
In-Reply-To: <27183@nixpkgs.nixlore.dev>
References: <27183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27183#issuecomment-313634444
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not support `non-legacy` mounts at the moment as they rely on the assumption that hardware is immediately available instead of using event-based mechanism provided by udev like all other filesystems on linux. This might be fixed by https://github.com/zfsonlinux/zfs/pull/4943
Since zfs mountpoints are not included in fstab, it also breaks horrible if non-zfs mounts are on top of a zfs dataset, since `mount` or the systemd's mount generator cannot interfere proper hierarchical dependencies.
That being said there is a generator required before we can turn this on, because this can result in unbootable systems due race conditions between zfs and mountpoints on top of that. If you really insist on using this feature please implement it yourself, we cannot guarantee stability for the general case.
