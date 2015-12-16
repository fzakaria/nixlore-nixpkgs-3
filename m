From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplified totalmem calculation for zram.nix
Date: Wed, 16 Dec 2015 07:07:59 +0000
Message-ID: <11737.c165018614@nixpkgs.nixlore.dev>
In-Reply-To: <11737@nixpkgs.nixlore.dev>
References: <11737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11737#issuecomment-165018614
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that:

> Prior to kernel 3.15, each zram device contains it's own compression buffer, memory pools and other metadata as well as per-device locks. This can become a serious bottleneck for multi-core machines. To work around this problem, zram is capable of initializing multiple devices. For this reason, the recommended amount of devices for swap is 1 per cpu core for kernels prior to 3.15. 

This means at 3.15 or higher, one should be able to just:

```
echo $(nproc) > /sys/block/zram0/max_comp_streams
```

What do you think?
