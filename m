From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: do not use nogroup
Date: Tue, 23 Jul 2019 10:03:41 +0000
Message-ID: <65078.rc306234813@nixpkgs.nixlore.dev>
In-Reply-To: <65078.rc305576624@nixpkgs.nixlore.dev>
References: <65078@nixpkgs.nixlore.dev> <65078.rc305576624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65078#discussion_r306234813
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -403,18 +403,12 @@ in {
> [...]
> -                chmod 400 ${cfg.configDir}/cert.pem
> +                install -Dm400 -o ${cfg.user} -g ${cfg.group} ${toString cfg.declarative.cert} ${cfg.configDir}/cert.pem
>                ''}
>                ${optionalString (cfg.declarative.key != null) ''
> -                cp ${toString cfg.declarative.key} ${cfg.configDir}/key.pem
> -                chown ${cfg.user}:${cfg.group} ${cfg.configDir}/key.pem
> -                chmod 400 ${cfg.configDir}/key.pem
> +                install -Dm400 -o ${cfg.user} -g ${cfg.group} ${toString cfg.declarative.key} ${cfg.configDir}/key.pem

We have 3 different types of services:

1. Those that need to store a limited amount of state that doesn't grow over time. We should just always use ```/var/lib/$whatever``` and not bother about making it configurable. This means we can use ```serviceConfig.StateDirectory``` and get all the handling for free.
2. Those that may or may not generate lots of data or due to their performance profile could require putting things elsewhere. In this case, we should be defaulting to ```/var/lib/$whatever``` but make things configurable. In this case we should use ```systemd-tmpfiles``` but maybe check not to put things into ```/home``` as that's not really the point of this.
3. Those with tons of data that simply doesn't belong here (think databases).

In case of 1, ```StateDirectory``` should handle it all.
In case of 2, either ```StateDirectory``` or tmpfiles depending on configuration.
In case of 3, tmpfiles should do the trick.

The manual handling of directories using the ```Pre``` stanzas is a pain and should go away except in exceptional cases.
