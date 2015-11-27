From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Fri, 27 Nov 2015 10:50:21 +0000
Message-ID: <11276.c160111765@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-160111765
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I have a different SSD altogether (Toshiba). Nothing else hardware-related in nixos configuration.

```
Device Model:     TOSHIBA THNSNJ512GCSU
Firmware Version: JULA0101
User Capacity:    512,110,190,592 bytes [512 GB]
```

Samsung has a pretty poor track record when it comes to Linux SSD firmware.. Can you check if the same happens if you boot with `libata.force=noncq` as per [this bug report](https://bugs.launchpad.net/ubuntu/+source/fstrim/+bug/1449005)?
