From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Wed, 06 Sep 2017 17:17:18 +0000
Message-ID: <24711.c327552956@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-327552956
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann managed to reproduce the same freezing/lockup on Debian by starting X without the discrete card enabled. He then confirmed that manually enabling the card before starting display-manager doesn't lock up X.

This procedure can be done automatically with

```nix
{
  services.xserver.displayManager.job.preStart = ''
    ${config.boot.kernelPackages.bbswitch}/bin/discrete_vga_poweron
  '';
}
```

If this workaround fixes the issue for other people, we should consider moving this into the bumblebee module
