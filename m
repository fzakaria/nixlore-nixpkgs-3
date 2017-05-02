From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XMonad extraPackages - value is a list while a set was expected,
Date: Tue, 02 May 2017 08:48:30 +0000
Message-ID: <23869.c298560947@nixpkgs.nixlore.dev>
In-Reply-To: <23869@nixpkgs.nixlore.dev>
References: <23869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23869#issuecomment-298560947
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For info I am on `nixos 17.03 stable` and this is working fine for me:
```
  services.xserver.windowManager = {
    xmonad.enable = true;
    xmonad.extraPackages = hpkgs: [
      hpkgs.taffybar
      hpkgs.xmonad-contrib
      hpkgs.xmonad-extras
    ];
    default = "xmonad";
  };
```
