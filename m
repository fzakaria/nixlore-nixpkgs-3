From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codimd: 1.4.0 -> 1.5.0
Date: Tue, 20 Aug 2019 19:32:55 +0000
Message-ID: <66711.r277392014@nixpkgs.nixlore.dev>
In-Reply-To: <66711@nixpkgs.nixlore.dev>
References: <66711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66711#pullrequestreview-277392014
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As already mentioned, the diff looks fine to me. Just built and tested locally, also created a simple NixOS container by running ``sudo nixos-container create snens --nixos-path `pwd`/nixos --config-file container.nix --local-address 10.242.1.2 --host-address 10.242.1.1`` with the following config to test CodiMD 1.5 in the browser:

``` nix
{
  services.codimd = {
    enable = true;
    configuration.dbURL = "sqlite:///var/lib/codimd/codimd.db";
    configuration.host = "0.0.0.0"; # just for testing purposes %) 
  };
  networking.firewall.allowedTCPPorts = [ 3000 ];
}
```

Oh and thanks a lot for your patience :D

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
