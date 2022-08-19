From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD should have more tools in its path
Date: Fri, 19 Aug 2022 08:12:41 +0000
Message-ID: <31117.c1220383094@nixpkgs.nixlore.dev>
In-Reply-To: <31117@nixpkgs.nixlore.dev>
References: <31117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31117#issuecomment-1220383094
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

following the advice of @jkryl and hitting `Error: Failed instance creation: Failed creating instance from image: Error creating LVM logical volume: Error making filesystem on LVM logical volume: Failed to run: mkfs.ext4 -E nodiscard,lazy_itable_init=0,lazy_journal_init=0 /dev/vg/images_*` I found [here](https://discuss.linuxcontainers.org/t/solved-failed-to-run-mkfs-ext4-when-creating-new-instance-on-lvm-volume/9570) that one should also add `e2fsprogs` to lxd path as such 
```
systemd.services.lxd.path = with pkgs; [ lvm2 thin-provisioning-tools e2fsprogs ];
```
