From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: Add overrides
Date: Wed, 16 Nov 2016 20:28:17 +0000
Message-ID: <20474.c261062050@nixpkgs.nixlore.dev>
In-Reply-To: <20474@nixpkgs.nixlore.dev>
References: <20474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20474#issuecomment-261062050
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually built. \o/

Looking at the ghcjsHEAD implementation, I find the following though:
``` diff
20d19
< , ghcjs-prim
44,45c43,44
<     rev = "8c549931da27ba9e607f77195208ec156c840c8a";
<     sha256 = "0yg9bnabja39qysh9pg1335qbvbc0r2mdw6cky94p7kavacndfdv";
---
>     rev = "b000a4f4619b850bf3f9a45c9058f7a51e7709c8";
>     sha256 = "164v0xf33r6mnympp6s70v8j6g7ccyg7z95gjp43bq150ppvisbq";
52c51
< , shims ? import ./shims.nix { inherit fetchFromGitHub; }
---
> , shims ? import ./head_shims.nix { inherit fetchFromGitHub; }
56c55
<   version = "0.2.0";
---
>   version = "0.2.020161101";
64,65c63,64
<     rev = "689c7753f50353dd05606ed79c51cd5a94d3922a";
<     sha256 = "076020a9gjv8ldj5ckm43sbzq9s6c5xj6lpd8v28ybpiama3m6b4";
---
>     rev = "899c834a36692bbbde9b9d16fe5b92ce55a623c4";
>     sha256 = "024yj4k0dxy7nvyq19n3xbhh4b4csdrgj19a3l4bmm1zn84gmpl6";
81c80
<     ghcjs-prim regex-posix libiconv
---
>     regex-posix libiconv
```
That’s the whole diff between 180 line `default.nix` and `head.nix`. Rather crude.

Edit: I fixed that in https://github.com/NixOS/nixpkgs/pull/20493
