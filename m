From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Fri, 14 Feb 2020 20:03:28 +0000
Message-ID: <75389.rc379620385@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.60c8c366989c@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.60c8c366989c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r379620385
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -409,8 +409,7 @@ mapAliases ({
>    slurm-llnl-full = slurm-full; # renamed July 2017
>    slurm-full = slurm; # added 2018-05-1
>    smbclient = samba; # added 2018-04-25
> -  slim = throw "slim has been removed. Please use a different display-manager"; # added 2019-11-11
> -  slimThemes = throw "slimThemes has been removed because slim has been also"; # added 2019-11-11
> +  slim = slim-ng; # added 2019-11-11
>    net_snmp = net-snmp; # added 2019-12-21

This isn't correct. An alias is supposed to be a bind to something that's equivalent, and we've already addressed that it isn't anymore.

```
slim = throw "slim has been removed. Please use the replacement slim-ng or a different display-manager"
```
