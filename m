From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip: "printer stopped, filter failed" status
Date: Fri, 07 Apr 2017 22:37:25 +0000
Message-ID: <24662.c292668238@nixpkgs.nixlore.dev>
In-Reply-To: <24662@nixpkgs.nixlore.dev>
References: <24662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24662#issuecomment-292668238
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have upgraded the system to
```
> nixos-version
17.09pre105060.0a6a06346a (Hummingbird)
```
The error messages are the same.

Then I realized that the driver picker started by
 `$(nix-build '<nixpkgs>' --no-out-link -A hplip)/bin/hp-setup`
 offers **`hp-laserjet_500_color_m551-ps.ppd.gz`** exactly matching the model of my printer, which **is not offered by the CUPS Web interface**. That made me think that `hp-laserjet_500_color_m551-ps.ppd.gz` is tainted somehow and I better try some other driver that is in the options offered by the CUPS.

I made a short in the dark and picked "HP Color LaserJet 5, hpcups 3.16.11" from the CUPS list.
**The selected driver works fine with my printer**.
