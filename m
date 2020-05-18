From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Connect non-functional on Sway
Date: Mon, 18 May 2020 04:13:25 +0000
Message-ID: <87785.c629935325@nixpkgs.nixlore.dev>
In-Reply-To: <87785@nixpkgs.nixlore.dev>
References: <87785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87785#issuecomment-629935325
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `networking.firewall.enable` defaults to `true`, so if you aren't explicitly disabling the firewall or opening ports, then it's possible you have a firewall enabled which is blocking the necessary ports. You could try temporarily setting it to false, and if that works

Holy cow! That really did work.

> `network.firewall.allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];` and `network.firewall.allowedUDPPortRanges = [ { from = 1714; to = 1764; } ];`

It seems like it's `networking` rather than `network` (got an error pasting your exact thing at first), but it seems like this worked now! I did the pairing while the firewall was disabled, then enabled it and added your suggest settings and I'm still paired, so I think that means it worked. I will consider this solved for now and close the issue. If it's broken on reboot or something, guess I'll then come back.

Thank you for the help @Thra11 (and also @doronbehar )
