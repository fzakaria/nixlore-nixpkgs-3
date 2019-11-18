From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 18 Nov 2019 21:18:21 +0000
Message-ID: <73223.rc347614279@nixpkgs.nixlore.dev>
In-Reply-To: <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r347614279
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -241,21 +273,20 @@ in {
> [...]
>      systemd.services = mapAttrs' (pool: poolOpts:
>        nameValuePair "phpfpm-${pool}" {
>          description = "PHP FastCGI Process Manager service for pool ${pool}";
> -        after = [ "network.target" ];
> -        wantedBy = [ "phpfpm.target" ];
> -        partOf = [ "phpfpm.target" ];
> +        # https://freedesktop.org/wiki/Software/systemd/DaemonSocketActivation/
> +        environment.FPM_SOCKETS = "${poolOpts.socket}=3";

Is the file descriptor no. 3 really correct in this case? Documentation is really sparse on that one…
