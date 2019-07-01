From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Mon, 01 Jul 2019 14:51:53 +0000
Message-ID: <63821.rc299081688@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc299037089@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc299037089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r299081688
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -23,9 +23,11 @@ let
> [...]
>  
>      ${toString (map (server: "server " + server + " iburst\n") cfg.servers)}
> +
> +    ${cfg.extraConfig}
>    '';
>  
> -  ntpFlags = "-c ${configFile} -u ${ntpUser}:nogroup ${toString cfg.extraFlags}";
> +  ntpFlags = "-c ${configFile} -N -u ${ntpUser}:nogroup ${toString cfg.extraFlags}";

You don't need to minimize the diff. I think it's nice if NixOS has great, pleasantly surprising default configs. If you think 90% of people would want to use it with `-N` then please add it :)

I just wanted to make sure it's a good idea since the manual says it will result in ntpd being scheduled with a higher priority than the other processes - so that might affect system performance. (Which is probably of little disturbance with ntpd - but I wouldn't know).

If you think it should be the default but you should be able to turn it off  easily, add a config option for it and have it default to `true`.
