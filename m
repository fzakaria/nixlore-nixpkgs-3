From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Connect non-functional on Sway
Date: Sun, 17 May 2020 19:14:57 +0000
Message-ID: <87785.c629846291@nixpkgs.nixlore.dev>
In-Reply-To: <87785@nixpkgs.nixlore.dev>
References: <87785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87785#issuecomment-629846291
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't believe I have a firewall enabled. All the lines with "firewall" in my config are commented out.

`networking.firewall.enable` defaults to `true`, so if you aren't explicitly disabling the firewall or opening ports, then it's possible you have a firewall enabled which is blocking the necessary ports. You could try temporarily setting it to false, and if that works, setting something like `network.firewall.allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];` and `network.firewall.allowedUDPPortRanges = [ { from = 1714; to = 1764; } ];` (I think that's the right ports for kdeconnect?).
