From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/fail2ban: Make default settings optional/changable
Date: Sat, 08 Jun 2019 16:38:20 +0000
Message-ID: <62734.c500138730@nixpkgs.nixlore.dev>
In-Reply-To: <62734@nixpkgs.nixlore.dev>
References: <62734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62734#issuecomment-500138730
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to use settings for the DEFAULT and ssh-iptables jails that differ from those automatically set by the module, but there's currently no (easily discoverable?) way of doing so.

The common solution for overrides in the NixOS module system is to use [priorities](https://nixos.org/nixos/manual/#sec-option-definitions). In your case you could do something like this:

``` nix
{ lib, ... }:
{
  services.fail2ban = {
    enable = true;
    jails.DEFAULT = lib.mkForce ''
      # custom DEFAULT jail
    '';
  };
}
```

> I think wrapping these default jail definitions with mkDefault (which would have the drawback of throwing all default settings out the window if users want only 1 thing changed) or making more options for the most common settings + "extraConfig" would be better. slightly_smiling_face

`extraConfig` is IMHO not a good idea since you'll loose the entire merging capabilities you currently have which means that you can't remove or override jails defined by other modules.

I think we could introduce some kind of `recommendedJailDefaults` which defaults to true, similar too the ["recommended" options in the nginx module](https://nixos.org/nixos/options.html#services.nginx.recommended).
