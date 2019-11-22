From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Fri, 22 Nov 2019 12:49:46 +0000
Message-ID: <73223.rc349580087@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc347614279@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc347614279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r349580087
X-GitHub-Login: aanderse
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

@florianjacob I'm really not sure what to say. There is hardly any documentation on this, so all I can do is go off that. I have found a number of examples on the internet that agree with this documentation, so at least I know other people are doing it too :man_shrugging:
