From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Giving the loopback network interface an alias IP in configuration.nix seems tricky
Date: Tue, 07 Apr 2015 05:12:51 +0000
Message-ID: <7227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7227
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried the following:

``` nix
{
 networking.interfaces."lo:metadata".ip4 = [
    { address = "169.254.169.254"; prefixLength = 16; }
  ];
}
```

which should assign an alias (`ifconfig` happily accepts the colon syntax in NixOS). Instead it tells me: "invalid character ‘:’ in name ‘unit-network-addresses-lo:metadata.service'"

I also tried:

``` nix
{
  networking.interfaces.lo.ip4 = [
    { address = "127.0.0.1"; prefixLength = 8; }
    { address = "169.254.169.254"; prefixLength = 16; }
  ];
}
```

which doesn't throw an error but also doesn't get me an alias.

Is it not currently possible to alias the loopback interface via NixOS configuration, or am I missing something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7227
