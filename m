From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newlib is missing hardware floating support
Date: Wed, 28 Nov 2018 21:08:11 +0000
Message-ID: <51184.c442605103@nixpkgs.nixlore.dev>
In-Reply-To: <51184@nixpkgs.nixlore.dev>
References: <51184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51184#issuecomment-442605103
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314

About `eabihf`, what do you mean? Based on the example for `arm-none-eabi`, I tried a few variation of:
```
import <nixpkgs> {
  crossSystem = {
    config = XXX;
    libc = "newlib";
  };
};
```
where `XXX` was:

- `arm-none-eabihf`: nix error `Target specification with 3 components is ambiguous`
- `arm-none-gnueabihf`: same
- `arm-unknown-none-eabihf`: nix error `Unknown ABI: eabihf`
- `arm-unknown-none-gnueabihf`: build error:
```
...
checking target system type... Invalid configuration `arm-unknown-none-gnueabihf': machine `arm-unknown-none' not recognized
configure: error: /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ./config.sub arm-unknown-none-gnueabihf failed
builder for '/nix/store/317r53lkbpdfmi4v39gc4zi263py1ls8-arm-unknown-none-gnueabihf-binutils-2.30.drv' failed with exit code 1
```
