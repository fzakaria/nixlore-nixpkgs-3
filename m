From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mount ZFS filesystems as of ZFS 0.6.5 update
Date: Tue, 15 Sep 2015 11:11:54 +0000
Message-ID: <9850.c140356231@nixpkgs.nixlore.dev>
In-Reply-To: <9850@nixpkgs.nixlore.dev>
References: <9850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9850#issuecomment-140356231
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. Non-default properties on the fs that is failing to mount:

```
NAME                  PROPERTY              VALUE                  SOURCE
snu1_root/ROOT/nixos  mountpoint            legacy                 local
snu1_root/ROOT/nixos  compression           lz4                    inherited from snu1_root
snu1_root/ROOT/nixos  relatime              on                     inherited from snu1_root
```

All supported feature flags on the git version are enabled for the pool. I tried using 0.6.5 with kernels 3.18, 4.1 and 4.2, all of them had the same issue.

It's possible the issue only occurs inside the initramfs environment, given both me and @nathanielbaxter were testing with ZFS root systems.
