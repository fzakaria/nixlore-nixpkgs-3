From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Mon, 01 Jul 2019 17:52:15 +0000
Message-ID: <63821.rc299153107@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc299037089@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc299037089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r299153107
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

Minimizing the diff was only part of the reasoning.

I removed it because Debian and archlinux  also don't ship with -N by default. In general I agree with strong reasonable defaults. However it likely that is most people don't really care about sub milisecond time accuracy, making -N less valuable and maybe surprising in retrospect.

Plus `extraFlags = [ "-N" ];` is better than `disableHighPriority = True;`
