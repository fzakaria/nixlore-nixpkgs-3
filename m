From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager with L2TP and IPSec VPN is tricky to configure under sway, and sometimes doesn't work
Date: Thu, 18 Jul 2019 04:05:15 +0000
Message-ID: <64965.c512656471@nixpkgs.nixlore.dev>
In-Reply-To: <64965@nixpkgs.nixlore.dev>
References: <64965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64965#issuecomment-512656471
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just remembered about this module vpn.nix I have:
```
  services.strongswan = {
    enable = true;
    secrets = [
      "ipsec.d/ipsec.nm-l2tp.secrets"
    ];
  };
```
maybe instead we should have the networkmanager do
```
environment.etc."ipsec.secrets".text = ''
  include ipsec.d/ipsec.nm-l2tp.secrets
'';
```
when it detects the l2tp plugin but I am not sure how to do that. Maybe we would need to introduce a new option in networkmanager to add the nm-l2tp plugin and create the file.

I tend to connect physically to the private network and only as a last resort rely to nm-l2tp since it tends to not work regularly and I am not sure if it's blocked by the network or some l2tp breakage.
