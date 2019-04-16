From: "rprije" <rprije@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromecast doesn't work with NixOS firewall enabled
Date: Tue, 16 Apr 2019 13:02:39 +0000
Message-ID: <49630.c483649865@nixpkgs.nixlore.dev>
In-Reply-To: <49630@nixpkgs.nixlore.dev>
References: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-483649865
X-GitHub-Login: rprije
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromecast needs incoming UPnP/SSDP traffic over the ephemeral port range. I was able to get chromecast working from chrome browser by allowing UDP over the (default) ephemeral port range with the following nixos configuration:

networking.firewall.allowedUDPPortRanges = [ { from = 32768; to = 60999; } ];

That said, this didn't help with other applications such as gnomecast. For that I ended up just disabling the firewall entirely.
