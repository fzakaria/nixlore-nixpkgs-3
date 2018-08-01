From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Wed, 01 Aug 2018 07:39:28 +0000
Message-ID: <44284.c409480691@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-409480691
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@galaxite I bought the same XPS last month and I decided to return it. I got most of it to work properly, but I was getting a panic during resume after suspend, and that's a deal breaker for me. I was also having issues when connecting my wide screen.

Anyway, you can find my [/etc/nixos here](https://github.com/kalbasit/.nixpkgs/tree/p0/system). Make sure you are running the latest kernel.

IIRC the key settings that made it work, were:

```nix
boot.kernelPackages = pkgs.linuxPackages_latest;
services.xserver.videoDrivers = ["modesetting"];
boot.blacklistedKernelModules = ["nouveau"];
i18n.consoleFont = "latarcyrheb-sun32";  # will work without it, but it will make your life easier
```

EDIT: Oh, as for the shutdown issue, I was able to track it down to the X server refusing to die after you get the black screen, it was just stuck there. Try it by shutting down the system without ever having started X11.
