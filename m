From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix pulseaudio device access: #24259
Date: Mon, 27 Mar 2017 12:39:19 +0000
Message-ID: <24268.c289441048@nixpkgs.nixlore.dev>
In-Reply-To: <24268@nixpkgs.nixlore.dev>
References: <24268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24268#issuecomment-289441048
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build succeeds locally, on my machine, and indeed I'm using the resultant VirtualBox.

However, on Travis this build blows the 2G disk space limit: https://travis-ci.org/NixOS/nixpkgs/jobs/215361318#L879
```
878  /nix/store/ya481hkpjrnbwjrz8rrcn6yzd4ihc1bl-virtualbox-modules-5.1.18-3.10.105.drv
879  these paths will be fetched (676.97 MiB download, 1569.67 MiB unpacked):
```
...then, https://travis-ci.org/NixOS/nixpkgs/jobs/215361318#L2283:
```
2283  unpacking source archive /nix/store/0llwyj0qia7xj2k9qhw9n9dh6bbwjiid-linux-4.9.18.tar.xz
2284  source root is linux-4.9.18
2285  tar: linux-4.9.18/drivers/gpu/drm/amd/include/asic_reg/gca/gfx_8_1_sh_mask.h: Wrote only 7680 of 10240 bytes
2286  tar: linux-4.10.6/include/net/regulatory.h: Wrote only 1536 of 7801 bytes
2287  tar: linux-4.10.6/include/net/request_sock.h: Cannot write: No space left on device
```

I have no idea how much the disk limit ought to be raised to fix this.

One question is -- can this disk space limit be raised on a per-PR basis, or not?  Raising this globally would be problematic, since @grahamc rightfully pointed out on IRC that Travis isn't in business to allow huge builds to happen.
