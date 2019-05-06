From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot freezes on starting udev after 18.09 => 19.03 upgrade
Date: Mon, 06 May 2019 08:32:48 +0000
Message-ID: <60158.c489546677@nixpkgs.nixlore.dev>
In-Reply-To: <60158@nixpkgs.nixlore.dev>
References: <60158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60158#issuecomment-489546677
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rebuilt with the latest changes on 19.03 so that I would get kernel `5.0.13`, but I still have the same problem as before. 

However, when I made the following change:

```diff
+boot.kernelPackages = pkgs.linuxPackages_4_19;
-boot.kernelPackages = pkgs.linuxPackages_latest;
```
 
I was able to boot `4.19.39` without any problems.
