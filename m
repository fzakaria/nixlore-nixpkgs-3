From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage: use fix' to allow deep overriding of `pkgs` from within Nixpkgs
Date: Thu, 19 Jul 2018 20:54:11 +0000
Message-ID: <43828.c406411087@nixpkgs.nixlore.dev>
In-Reply-To: <43828@nixpkgs.nixlore.dev>
References: <43828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43828#issuecomment-406411087
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Statistics:
```
$ NIX_SHOW_STATS=1 nix-env -f . -qaP --meta --json --drv-path --show-trace >/dev/null
```
```
$ diff before after
2c2
<   time elapsed: 6.3265
---
>   time elapsed: 6.12604
12,14c12,14
<   sets allocated: 1240804 (393330248 bytes)
<   right-biased unions: 544820
<   values copied in right-biased unions: 12181948
---
>   sets allocated: 1240832 (396424696 bytes)
>   right-biased unions: 544834
>   values copied in right-biased unions: 12310798
18c18
<   number of thunks avoided: 5513756
---
>   number of thunks avoided: 5513770
22c22
<   total allocations: 734351336 bytes
---
>   total allocations: 737445784 bytes
24c24
<   total Boehm heap allocations: 909242384 bytes
---
>   total Boehm heap allocations: 912338480 bytes
```
