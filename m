From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: L2TP VPN "Cannot create run-dir " / how to restart network-manager with the latest derivations
Date: Thu, 19 Oct 2017 07:45:31 +0000
Message-ID: <30147.c337826603@nixpkgs.nixlore.dev>
In-Reply-To: <30147@nixpkgs.nixlore.dev>
References: <30147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30147#issuecomment-337826603
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg the patch got merged 2 years ago in https://github.com/NixOS/nixpkgs/pull/11351 or do you mean it might be the same problem emerging again ?

I believe I got strongswan + l2tp networkmanager plugin working (I can't say for certain yet as my VPN account doesn't allow me to test everything yet). I don't believe it was ever supposed to work as it is in in nix. I made it work with hacks and now I would like to upstream a proper nix(OS) solution. Thus I am looking for feedback on what modifications should be done (including l2tp upstream).

(Before starting as a sidenote I tried setting "secrets" from the strongswan service https://nixos.org/nixos/options.html#strongsw but I could not find if it was taken into account or not, the ipsec.secrets remaining empty).
So without the strongswan service running, here are the issues:
1. l2tp (i.e., the network manager plugin) first reads "/etc/ipsec.secrets" to check if it includes "includes ipsec.d/*.secrets" and if not tries to append to it. This doesn't work in nixos as strongswan secrets are in strongswan's store nix-store and thus l2tp can't write to it.
My current workaround for was to create a fake /etc/ipsec.secrets (unused) so that l2tp finds what he wants and doesn't trigger a write to it;
```
environment.etc."ipsec.secrets".text = ''
      # this is checked by l2tp
      include /etc/ipsec.d/*.secrets
      '';
      environment.etc."ipsec.d/stub".text = ''
        stub file to create ipsec.d
      '';
```
and then I patched strongswan default /nix/srotre/XXXXX-strongswan/etc/ipsec.secrets so that it include /etc/ipsec.d

2. Once the connection is successful, some package (ppp a priori) tries to generate /etc/ppp/resolv.conf (not to overwrite the system one /etc/resolv.conf) and it could not create it because the folder /etc/ppp doesn't exist
I thus create the /etc/ppp folder 'manually' via
```
  # maybe it should create it in /var/run
  environment.etc."ppp/stub".text = ''
  '';
```

Now I would like to have a working solution without all these manual `environment.etc."FILE".text = ''` but I am not sure how to do it. I could modify l2tp so that it looks into
/nix/srotre/XXXXX-strongswan/etc/ipsec.secrets instead but how to indicate to it the paths where to load l2tp secrets from ? (currently "/etc/ipsec.d") ?

As for  /etc/ppp/resolv.conf I thought resolv.conf would be in /var/run but there seems to be quite a few in /etc already:
fd resolv /etc                                                                                ~
/etc/resolv.conf
/etc/resolvconf.conf
