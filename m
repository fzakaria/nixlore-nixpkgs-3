From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-containers: dhcpcd not present even when explicity enabled in config
Date: Mon, 14 Oct 2019 13:53:53 +0000
Message-ID: <71119.c541691401@nixpkgs.nixlore.dev>
In-Reply-To: <71119@nixpkgs.nixlore.dev>
References: <71119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71119#issuecomment-541691401
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured it out myself: `networking.useDHCP` is set to false when building the container [here](https://github.com/NixOS/nixpkgs/blob/fe3da83b7e26b6f7cdde7a457a794c215d16e969/nixos/modules/virtualisation/containers.nix#L483). The following container definition works:

```nix
  containers.test = {
    privateNetwork = true;
    additionalCapabilities = [ "CAP_NET_ADMIN" ];
    config = {config, pkgs, ...}: {
      networking.useDHCP = lib.mkForce true;
    };
  };
```
