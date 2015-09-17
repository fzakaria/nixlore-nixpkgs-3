From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 UEFI install fails to boot with Nvidia (nouveau)
Date: Thu, 17 Sep 2015 17:09:30 +0000
Message-ID: <9893.c141153811@nixpkgs.nixlore.dev>
In-Reply-To: <9893@nixpkgs.nixlore.dev>
References: <9893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9893#issuecomment-141153811
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was indeed a nouveau issue.

```
Sep 17 18:56:49 nixos kernel: nouveau E[  DEVICE][0000:01:00.0] unknown chipset, 0x124020a1
Sep 17 18:56:49 nixos kernel: nouveau E[     DRM] failed to create 0x00000080, -22
Sep 17 18:56:49 nixos kernel: nouveau: probe of 0000:01:00.0 failed with error -22
```

I have a GTX 970 'Maxwell' which isn't supported until Linux 3.19 whereas I'm running 3.18.21.
http://www.phoronix.com/scan.php?page=news_item&px=MTg4NTg
