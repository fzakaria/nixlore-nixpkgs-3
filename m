From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: createHome attempts to create home directories before local filesystems are mounted
Date: Fri, 20 Jan 2017 19:18:19 +0000
Message-ID: <21928.c274155848@nixpkgs.nixlore.dev>
In-Reply-To: <21928@nixpkgs.nixlore.dev>
References: <21928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21928#issuecomment-274155848
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers -- that sheds a lot more light on it for me!

It looks like the correct behaviour here is that individual units list the specific mount points that they depend on, and systemd makes sure they don't start until those filesystems are mounted; they don't need to be ordered after local-fs.target, which isn't reached until *all* local filesystems are mounted. So, e.g., something that depends on /srv but not /home can start up as soon as /srv is mounted even if /home isn't available yet.

ZFS breaks that assumption because systemd doesn't know where the zfs mount points are unless you set mountpoint=legacy and manage the mounts by hand (which I haven't been doing for most mounts because I have 30+ datasets).

This explains why I'm seeing these problems but things work in general even without an after=local-fs.target ordering, and it also explains why making sure that `zfs mount -a` runs before local-fs.target is reached doesn't actually fix things.

zfs#4943 looks promising as a "proper" fix for this.

In the meantime, making sure that zfs datasets get mounted before sysinit.target seems to be a functioning workaround:

    systemd.targets.zfs = {
      wantedBy = ["local-fs.target" "multi-user.target"];
      wants = ["zfs-mount.service"];
      before = ["local-fs.target" "multi-user.target" "sysinit.target"];
    };
    systemd.services.zfs-mount.requires = ["zfs-import.target"];
