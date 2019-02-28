From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Thu, 28 Feb 2019 23:12:04 +0000
Message-ID: <47764.c468476967@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-468476967
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried
```nix
{
  layoutFile = builtins.toFile "layout" ''
    xkb_symbols {
      include "pc+us(dvp)+inet(evdev)+capslock(backspace)"
      key <LSGT> { [ Control_L ] };
      key <RWIN> { [ Break ] };
      modifier_map Control { <LSGT> };
    };
  '';
}
```
but no luck either, same result
