From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Thu, 26 May 2016 22:04:06 +0000
Message-ID: <15162.c222008432@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-222008432
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My friend suffered from the same issue. He has the same Wi-Fi card (BCM4360 14e4:43a0), and the network doesn't work on the Live CD. Unfortunately, he has no Ethernet...

b43 driver failed with:

```
b43-phy0 ERROR: FOUND UNSUPPORTED PHY (Analog 12, Type 11 (AC), Revision 1)
b43: probe of bcma0:1 failed with error -95
```

So I ended up packing a custom Live CD with the broadcom_sta. Can confirm it works fine.

I've checked up broadcom_sta is unfreeRedistributable (https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/broadcom-sta/default.nix#L45), so it would be nice to include it in the default image.
