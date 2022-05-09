From: "DarkaMaul" <DarkaMaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromecast doesn't work with NixOS firewall enabled
Date: Mon, 09 May 2022 12:40:13 +0000
Message-ID: <49630.c1121047102@nixpkgs.nixlore.dev>
In-Reply-To: <49630@nixpkgs.nixlore.dev>
References: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-1121047102
X-GitHub-Login: DarkaMaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Chromecast needs incoming UPnP/SSDP traffic over the ephemeral port range. I was able to get chromecast working from chrome browser by allowing UDP over the (default) ephemeral port range with the following nixos configuration:
> 
> networking.firewall.allowedUDPPortRanges = [ { from = 32768; to = 60999; } ];
> 
> That said, this didn't help with other applications such as gnomecast. For that I ended up just disabling the firewall entirely.

I know I'm late to the party but I managed to do set up `gnomecast` today.

```nix
networking.firewall = {
  allowedUDPPorts = [ 5353 ]; # For device discovery
  allowedUDPPortRanges = [{ from = 32768; to = 61000; }];   # For Streaming
  allowedTCPPorts = [ 8010 ];  # For gnomecast server
};
```

However, I had to also to fix the `GNOMECAST_HTTP_PORT` for the package installation.

Hope the next one googling the issue would find it useful. ;)
