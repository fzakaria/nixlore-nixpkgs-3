From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] U-Boot: add Pi4 variants and support in uboot-builder
Date: Sat, 09 May 2020 07:30:43 +0000
Message-ID: <87244.c626121969@nixpkgs.nixlore.dev>
In-Reply-To: <87244@nixpkgs.nixlore.dev>
References: <87244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87244#issuecomment-626121969
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Indeed it's not quite there, the dtb is missing from u-boot but already available in `linux-5.6` but I can't even get serial output even with u-boot fork

```
    src = fetchFromGitHub {
      owner = "agherzan";
      repo = "u-boot";
      rev = "ag/rpi4";
      sha256 = "1cy58h9ljqw7yhv18n11c13pp70r98ldjbnsafmapc9mfn3gzhpa";
    };  
```

Also tried adding `armstub8-gic.bin` and copied `bcm2711-rpi-4-b.dtb` to first partition as suggested in @samueldr s PR which I've totally missed as it was hiding in `23 hidden items` of the pi support issue :(.

I'll close this for now and possibly reopen when mainline `u-boot` is ready - I've discovered one more cross issue during this and created #87344
