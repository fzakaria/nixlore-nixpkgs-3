From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Mon, 01 Jul 2019 14:13:35 +0000
Message-ID: <63821.rc299062470@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc299037089@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc299037089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r299062470
X-GitHub-Login: georgyo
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

Yes, if you care about a have a highly accurate system clock. A system under high load will have scheduling delays, which leads to increase jitter. I have never worked in a place that hasn't had -N.

Though, you are right that this can just be added to extraFlags, further reducing this diff.
