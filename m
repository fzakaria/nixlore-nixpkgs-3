From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Kernel_warning_about_zswap_during_boot_after_16.03_?= =?utf-8?q?=E2=86=92_16.09?=
Date: Thu, 15 Sep 2016 03:00:36 +0000
Message-ID: <18533.c247220757@nixpkgs.nixlore.dev>
In-Reply-To: <18533@nixpkgs.nixlore.dev>
References: <18533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18533#issuecomment-247220757
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I can gather from `dmesg` is that zbud is loaded if I put it into `boot.initrd.kernelModules` or `boot.initrd.availableKernelModules` but too late.

```
[    0.590548] zswap: compressor lz4 not available, using default lzo
[    0.590715] zswap: default zpool zbud not available
[    0.590737] zswap: pool creation failed
...
[    1.288679] stage-1-init: loading module zbud...
[    1.290140] zbud: loaded
[    1.291221] stage-1-init: loading module lz4...
[    1.294255] stage-1-init: loading module lz4_compress...
```

I have no idea how to have it load even earlier than stage 1.
