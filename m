From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 support on Jetson TX1
Date: Sat, 29 Jul 2017 04:57:57 +0000
Message-ID: <27602.c318804311@nixpkgs.nixlore.dev>
In-Reply-To: <27602@nixpkgs.nixlore.dev>
References: <27602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27602#issuecomment-318804311
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind about the kernel version, I booted from your new install image using the latest NVIDIA `u-boot` (`U-Boot 2016.07-g0ce7ca2 (Jul 20 2017 - 00:37:03 -0700)`).

You're right that the `nouveau` problem doesn't manifest with the NVIDIA `u-boot`, and the `xusb.bin` problem is resolved with your new install image. 

However, on my board, at least, I still don't get MP support with the `fdtfile` and `fdt_copy_node_names` settings:

```
[    0.000000] /cpus/cpu@1: missing enable-method property
[    0.000000] /cpus/cpu@2: missing enable-method property
[    0.000000] /cpus/cpu@3: missing enable-method property
```

See https://gist.github.com/dhess/74d8304344f5ef218b2d0ad950b08a3d for the full bring-up log, including where I interrupted the boot to print the values of those `u-boot` environment variables.

I guess I'll try an older NVIDIA `u-boot`.
