From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 22:09:48 +0000
Message-ID: <31567.c343772222@nixpkgs.nixlore.dev>
In-Reply-To: <31567@nixpkgs.nixlore.dev>
References: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567#issuecomment-343772222
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[hexd.build.err.log](https://github.com/NixOS/nixpkgs/files/1465151/hexd.build.err.log)

This is stderr of `nix-build -v -A hexd`, issued after changing the hash in the derivation to all z's.

Edit: oh, with `-vv` I see this at the end:
```
...
instantiated ‘unzip-6.0’ -> ‘/nix/store/fs0pqs584ka5hj2bfb915zy2bdmd4nxl-unzip-6.0.drv’
instantiated ‘source’ -> ‘/nix/store/hkyfbnzd2kjalq2bdqj81pvazpx1vg0j-source.drv’
instantiated ‘hexd-2017-11-12’ -> ‘/nix/store/qjwb50la23smwvmdb681yk90pk85586p-hexd-2017-11-12.drv’
derivation is /nix/store/qjwb50la23smwvmdb681yk90pk85586p-hexd-2017-11-12.drv
/nix/store/2q8wasr5zxn1cfp9jpgrfy3nd8clrcvq-hexd-2017-11-12
```

Here's the full log with `-vv`, for good mesaure: [hexd.build-vv.err.log](https://github.com/NixOS/nixpkgs/files/1465161/hexd.build-vv.err.log)
