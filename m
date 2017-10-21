From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Giving the loopback network interface an alias IP in configuration.nix seems tricky
Date: Sat, 21 Oct 2017 19:46:24 +0000
Message-ID: <7227.c338427736@nixpkgs.nixlore.dev>
In-Reply-To: <7227@nixpkgs.nixlore.dev>
References: <7227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7227#issuecomment-338427736
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use `lo` instead:

```nix
{
  networking.interfaces."lo".ip4 = [
   { address = "10.8.8.8"; prefixLength = 32; }
  ];
}
```

we cannot support arbitrary device names here due limitation of the script generator.
Should be fine with `systemd-networkd` though.
