From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Wed, 21 Aug 2019 09:43:08 +0000
Message-ID: <45392.c523382440@nixpkgs.nixlore.dev>
In-Reply-To: <45392@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#issuecomment-523382440
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It supports multiple peers per interface (as far as I can tell not the new PR).
> 
> It does support it.

I don't figure it out. I've tried to add this to the test

`
wireguardPeerConfig = {
    Endpoint = "192.168.1.3:51820";
    PublicKey = pubk;
    PresharedKeyFile = pkgs.writeText "psk.key" "yTL3sCOL33Wzi6yCnf9uZQl/Z8laSE+zwpqOHC4HhFU=";
    AllowedIPs = [ "10.0.0.3/32" ];
    PersistentKeepalive = 15;
};
`

but `error: attribute 'wireguardPeerConfig' at /nixpkgs/nixos/tests/systemd-networkd-wireguard.nix:26:13 already defined at /nixpkgs/nixos/tests/systemd-networkd-wireguard.nix:19:13`

> If you prefer merging this one, please do add the nixos test I wrote in #64040 .

done.

I've also removed the controversal part generating the systemd-networkd units from the options of networking.wireguard module.
