From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagios: various improvements
Date: Fri, 27 Dec 2019 13:22:52 +0000
Message-ID: <76551.rc361662429@nixpkgs.nixlore.dev>
In-Reply-To: <76551.patch.be25e45fc866@nixpkgs.nixlore.dev>
References: <76551@nixpkgs.nixlore.dev> <76551.patch.be25e45fc866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76551#discussion_r361662429
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/nagios.nix b/nixos/modules/services/monitoring/nagios.nix
> @@ -94,27 +104,44 @@ in
> [...]
> +        example = literalExample "[ ./objects.cfg ]";
>        };
>  
>        plugins = mkOption {
>          type = types.listOf types.package;
> -        default = [pkgs.nagiosPluginsOfficial pkgs.ssmtp];
> -        defaultText = "[pkgs.nagiosPluginsOfficial pkgs.ssmtp]";
> +        default = with pkgs; [pkgs.nagiosPluginsOfficial pkgs.ssmtp pkgs.mailutils];

```suggestion
        default = with pkgs; [ nagiosPluginsOfficial ssmtp mailutils ];
```
