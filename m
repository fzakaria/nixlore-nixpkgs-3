From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: big \ many fonts stall the display manager (lightdm) and prevent login
Date: Sat, 27 Aug 2016 14:51:15 +0000
Message-ID: <18035.c242921536@nixpkgs.nixlore.dev>
In-Reply-To: <18035@nixpkgs.nixlore.dev>
References: <18035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18035#issuecomment-242921536
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration.nix linked above is far from minimal ... A minimal config would be something like

```
{ pkgs, ... }:
{
  services.xserver.enable = true;
  fonts.fonts = [ pkgs.nerdfonts ];
  # Strictly unnecessary, lets us test login if we get that far:
  users.mutableUsers = false;
  users.users.foo = { isNormalUser = true; password = "foo"; };
}
```

To assess interaction with audit, build one config with `boot.kernelParams = [ "audit=0" ]` and one without.
