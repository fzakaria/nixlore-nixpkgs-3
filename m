From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 15.09 UEFI install fails to boot with Nvidia (nouveau)
Date: Wed, 16 Sep 2015 20:40:20 +0000
Message-ID: <9893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9893
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a new UEFI installation of 15.09 on my desktop featuring an Nvidia graphics card. The installation succeeded however, when booting the system it got stuck. I guess it uses the nouveau driver by default. I solved it by using the proprietary nvidia driver 

```
services.xserver.videoDrivers = [ nvidia ];
```

and of course enabling the non-free packages

```
nixpkgs.config.allowUnfree = true;
```

Anyway, I thought it be good to add this here in case others get stuck with the same issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9893
