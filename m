From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install `displaylink`.
Date: Sun, 07 May 2017 12:43:51 +0000
Message-ID: <25169.c299704025@nixpkgs.nixlore.dev>
In-Reply-To: <25169@nixpkgs.nixlore.dev>
References: <25169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25169#issuecomment-299704025
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aloiscochard, you are not using the correct branch. If you were you would see version 1.3.52 and not 1.1.62.


1. Set the proper display driver (in configuration.nix):
``` nix
{
  services.xserver.videoDrivers = [ "displaylink" ];
}
```

2. Then build against @abbraddar's branch:
``` shell
sudo nixos-rebuild boot -I nixpkgs=https://github.com/abbradar/nixpkgs/archive/displaylink.tar.gz
```

3. Reboot
