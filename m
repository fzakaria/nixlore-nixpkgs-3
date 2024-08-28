From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon graphics ring stalled issue
Date: Wed, 28 Aug 2024 15:03:24 +0000
Message-ID: <39573.c2315618289@nixpkgs.nixlore.dev>
In-Reply-To: <39573@nixpkgs.nixlore.dev>
References: <39573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39573#issuecomment-2315618289
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant. I'm experiencing this with default drivers using AMD FX-7500 Radeon R7 on nixos-unstable for months.

Usually I get this after resuming from hibernation, but recently I got it while actively using the device.

```
[ 1276.432226] radeon 0000:00:01.0: ring 0 stalled for more than 10271msec
[ 1276.432248] radeon 0000:00:01.0: GPU lockup (current fence id 0x0000000000026a51 last fence id 0x0000000000026a93 on ring 0)
```
[Full kernel log](https://github.com/user-attachments/files/16785233/amd-crash.log)

I'm going to try the `amdgpu` driver.
