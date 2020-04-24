From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: use parallel pbzip2 implementation
Date: Fri, 24 Apr 2020 14:28:18 +0000
Message-ID: <85941.c619044746@nixpkgs.nixlore.dev>
In-Reply-To: <85941@nixpkgs.nixlore.dev>
References: <85941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85941#issuecomment-619044746
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to use `zstd` for the final compression of the image (zstd is already a dependency as it decompresses the rootfs image).

What do you think? cc @lovesegfault @AmineChikhaoui

`zstd -T4`:
* output size: 614908377 (decrease of 2%)
* duration: 10 seconds (95% faster) :exploding_head: 
```
real	0m10.069s
user	0m36.025s
sys	0m1.431s
```

It seems that zstd is even in the Debian stable, so this change might be worth considering.
