From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3-3.6.4 could not download from any binary cache
Date: Tue, 16 Jan 2018 07:55:47 +0000
Message-ID: <33852.c357880151@nixpkgs.nixlore.dev>
In-Reply-To: <33852@nixpkgs.nixlore.dev>
References: <33852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33852#issuecomment-357880151
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working somewhat:

After install finished:
reboot

Then login and:
sudo sed -i 's/text\.nix/graphical.nix/' /etc/nixos/configuration.nix
sudo nixos-rebuild switch

Now do one final reboot or gnome will logout after login:
reboot

Working Gnome Desktop.

I think this ticket should stay open as there are some outstanding issues:

1. nixos-install and nixos-rebuild should allow the `--fallback` and `--keep-going` commands.  And likely more that make sense from the other nix* commands.

2. How could it be my workaround works?  How could the initial install be different when using the exact same config input? That's got to violate nixos's core principal - same input => same ouput!
